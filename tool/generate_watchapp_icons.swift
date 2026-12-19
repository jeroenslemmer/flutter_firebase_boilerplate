import CoreGraphics
import Foundation
import ImageIO

func url(_ file: String) -> URL { URL(fileURLWithPath: file) }
func read(_ file: String) -> CGImage {
  CGImageSourceCreateImageAtIndex(CGImageSourceCreateWithURL(url(file) as CFURL, nil)!, 0, nil)!
}
let source = read("assets/branding/watchapp.png")
let color = CGColorSpace(name: CGColorSpace.sRGB)!
func png(_ n: Int, opaque: Bool = false, scale: Double = 1) -> Data {
  let ctx = CGContext(
    data: nil, width: n, height: n, bitsPerComponent: 8, bytesPerRow: 0, space: color,
    bitmapInfo: (opaque ? CGImageAlphaInfo.noneSkipLast : .premultipliedLast).rawValue)!
  let side = Double(n)
  if opaque {
    ctx.setFillColor(red: 240 / 255.0, green: 126 / 255.0, blue: 20 / 255.0, alpha: 1)
    ctx.fill(CGRect(x: 0, y: 0, width: n, height: n))
  }
  ctx.interpolationQuality = .high
  ctx.draw(
    source,
    in: CGRect(
      x: side * (1 - scale) / 2, y: side * (1 - scale) / 2, width: side * scale,
      height: side * scale))
  let out = NSMutableData()
  let dest = CGImageDestinationCreateWithData(out, "public.png" as CFString, 1, nil)!
  CGImageDestinationAddImage(dest, ctx.makeImage()!, nil)
  precondition(CGImageDestinationFinalize(dest))
  return out as Data
}
func save(_ file: String, _ n: Int, opaque: Bool = false, scale: Double = 1) throws {
  try png(n, opaque: opaque, scale: scale).write(to: url(file), options: .atomic)
  let image = read(file)
  precondition(image.width == n && image.height == n)
  if opaque {
    precondition([CGImageAlphaInfo.none, .noneSkipFirst, .noneSkipLast].contains(image.alphaInfo))
  }
}
for os in ["ios", "macos"] {
  let dir = os + "/Runner/Assets.xcassets/AppIcon.appiconset/"
  let json =
    try JSONSerialization.jsonObject(with: Data(contentsOf: url(dir + "Contents.json")))
    as! [String: Any]
  for row in json["images"] as! [[String: String]] {
    let n = Int(Double(row["size"]!.split(separator: "x")[0])! * Double(row["scale"]!.dropLast())!)
    try save(dir + row["filename"]!, n, opaque: os == "ios")
  }
}
try save("android/app/src/main/res/drawable-nodpi/watchapp_foreground.png", 512)
for (density, n) in ["mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192] {
  try save("android/app/src/main/res/mipmap-" + density + "/ic_launcher.png", n)
}
for n in [192, 512] {
  try save("web/icons/Icon-\(n).png", n)
  try save("web/icons/Icon-maskable-\(n).png", n, opaque: true, scale: 0.80)
}
try save("web/favicon.png", 32, scale: 1.10)
try save("web/icons/apple-touch-icon.png", 180, opaque: true)
let sizes = [16, 24, 32, 48, 64, 128, 256]
var header = Data([0, 0, 1, 0, UInt8(sizes.count), 0])
var payload = Data()
func field(_ value: Int) -> Data { withUnsafeBytes(of: UInt32(value).littleEndian) { Data($0) } }
for n in sizes {
  let bytes = png(n)
  let size = UInt8(n % 256)
  header.append(contentsOf: [size, size, 0, 0, 1, 0, 32, 0])
  header.append(field(bytes.count))
  header.append(field(6 + 16 * sizes.count + payload.count))
  payload.append(bytes)
}
try (header + payload).write(to: url("windows/runner/resources/app_icon.ico"))

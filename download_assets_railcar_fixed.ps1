$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$outDir = Join-Path $root 'assets\ext'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

$items = @(
  @{ Url = 'https://ajax.googleapis.com/ajax/libs/webfont/1.6.26/webfont.js'; File = 'webfont.js' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69e58d6ec2b4a9bab1b39ff7_c132b551-db00-4214-a117-248ffcae7829.avif'; File = '69e58d6ec2b4a9bab1b39ff7_c132b551-db00-4214-a117-248ffcae7829.avif' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69e58d6ec2b4a9bab1b39ffb_964a684a-9a91-4037-b718-32ff99e63227.avif'; File = '69e58d6ec2b4a9bab1b39ffb_964a684a-9a91-4037-b718-32ff99e63227.avif' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69e58d6ec2b4a9bab1b3a011_2a83f653-e54a-4f18-be75-b2e2e0a1c597.avif'; File = '69e58d6ec2b4a9bab1b3a011_2a83f653-e54a-4f18-be75-b2e2e0a1c597.avif' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69e58d6ec2b4a9bab1b3a018_766b72a0-fca1-4dc8-b148-5af311577903.avif'; File = '69e58d6ec2b4a9bab1b3a018_766b72a0-fca1-4dc8-b148-5af311577903.avif' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69e58d6ec2b4a9bab1b3a01e_92e4ea96-fd01-4c98-88ca-300e0ae6a05b.avif'; File = '69e58d6ec2b4a9bab1b3a01e_92e4ea96-fd01-4c98-88ca-300e0ae6a05b.avif' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69e58d6ec2b4a9bab1b3a021_6fbb12d1-301b-41ae-9093-ce888868db8d.avif'; File = '69e58d6ec2b4a9bab1b3a021_6fbb12d1-301b-41ae-9093-ce888868db8d.avif' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ed239900130569cd640562_MainMenu-p-1080.jpg'; File = '69ed239900130569cd640562_MainMenu-p-1080.jpg' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ed239900130569cd640562_MainMenu-p-1600.jpg'; File = '69ed239900130569cd640562_MainMenu-p-1600.jpg' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ed239900130569cd640562_MainMenu-p-500.jpg'; File = '69ed239900130569cd640562_MainMenu-p-500.jpg' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ed239900130569cd640562_MainMenu-p-800.jpg'; File = '69ed239900130569cd640562_MainMenu-p-800.jpg' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ed239900130569cd640562_MainMenu.jpg'; File = '69ed239900130569cd640562_MainMenu.jpg' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ed23dc73834b1ea74dc71a_TeamLOGO-p-500.jpg'; File = '69ed23dc73834b1ea74dc71a_TeamLOGO-p-500.jpg' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ed23dc73834b1ea74dc71a_TeamLOGO-p-800.jpg'; File = '69ed23dc73834b1ea74dc71a_TeamLOGO-p-800.jpg' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ed23dc73834b1ea74dc71a_TeamLOGO.jpg'; File = '69ed23dc73834b1ea74dc71a_TeamLOGO.jpg' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ed2422363bfce88496bba4_GameLOGO-p-500.png'; File = '69ed2422363bfce88496bba4_GameLOGO-p-500.png' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ed2422363bfce88496bba4_GameLOGO.png'; File = '69ed2422363bfce88496bba4_GameLOGO.png' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/69ee851e66b79a6cd8d0b724_Adobe_Express_-_Recording_2026-04-25_202247.gif'; File = '69ee851e66b79a6cd8d0b724_Adobe_Express_-_Recording_2026-04-25_202247.gif' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/css/railcar-pre-order.webflow.shared.7bee49372.css'; File = 'railcar-pre-order.webflow.shared.7bee49372.css' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/js/webflow.091539c0.4743f14760925076.js'; File = 'webflow.091539c0.4743f14760925076.js' },
  @{ Url = 'https://cdn.prod.website-files.com/69e58ce8fa13188537037c24/js/webflow.schunk.ab67fa3334aa6a05.js'; File = 'webflow.schunk.ab67fa3334aa6a05.js' },
  @{ Url = 'https://cdn.prod.website-files.com/gsap/3.15.0/SplitText.min.js'; File = 'SplitText.min.js' },
  @{ Url = 'https://cdn.prod.website-files.com/gsap/3.15.0/gsap.min.js'; File = 'gsap.min.js' },
  @{ Url = 'https://cdn.prod.website-files.com/img/favicon.ico'; File = 'favicon.ico' },
  @{ Url = 'https://cdn.prod.website-files.com/img/webclip.png'; File = 'webclip.png' },
  @{ Url = 'https://d3e54v103j8qbb.cloudfront.net/js/jquery-3.5.1.min.dc5e7f18c8.js?site=69e58ce8fa13188537037c24'; File = 'jquery-3.5.1.min.dc5e7f18c8.js' }
)

foreach ($item in $items) {
  $dest = Join-Path $outDir $item.File
  Write-Host "fetch $($item.File)"
  try {
    Invoke-WebRequest -Uri $item.Url -OutFile $dest -UseBasicParsing
  } catch {
    Write-Host "FAILED $($item.Url)" -ForegroundColor Red
    throw
  }
}
Write-Host "Done. Files saved to $outDir"

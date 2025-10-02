#
# Be sure to run `pod lib lint CombineActive.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'CombineActive'
  s.version          = '0.1.20251002'
  s.summary          = 'CombineActive — RxSwift-style APIs for Apple Combine'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
  RxSwift-style APIs for Apple Combine.
                       DESC

  s.homepage         = 'https://github.com/lalawue/CombineActive'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'bug-fixer-sz' => 'kio_34@163.com' }
  s.source           = { :git => 'https://github.com/bug-fixer-sz/CombineActive.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '13.0'

  s.source_files = 'CombineActive/Classes/**/*'
  
  # s.resource_bundles = {
  #   'CombineActive' => ['CombineActive/Assets/*.png']
  # }

  # s.public_header_files = 'Pod/Classes/**/*.h'
  # s.frameworks = 'UIKit', 'MapKit'
  s.dependency 'CombineExt'
end

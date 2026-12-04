require "json"

Pod::Spec.new do |s|
    package = JSON.parse(File.read(File.join(File.dirname(__FILE__), "package.json")))
    s.name         = "RNYamap"
    s.version      = package["version"]
    s.summary      = package["description"]
    s.homepage     = package["homepage"]
    s.license      = "MIT"
    s.author       = { package["author"]["name"] => package["author"]["email"] }
    s.platform     = :ios, "13.0"
    s.source       = { :git => "https://github.com/author/RNYamap.git", :tag => "master" }
    s.source_files = "ios/**/*.{h,m,mm,cpp}"

    # YandexMapsMobile headers ship broken doc comments (-Wdocumentation noise)
    s.compiler_flags = "$(inherited) -Wno-documentation"

    s.static_framework = true

    if ENV['USE_YANDEX_MAPS_LITE'] == '1' then
        s.dependency "YandexMapsMobile", "4.45.0-lite"
    else
        s.xcconfig = { 'GCC_PREPROCESSOR_DEFINITIONS' => '$(inherited) USE_YANDEX_MAPS_FULL=1' }
        s.dependency "YandexMapsMobile", "4.45.0-full"
    end

    install_modules_dependencies(s)
end

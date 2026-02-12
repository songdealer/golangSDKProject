## iOS xcframework 추출 방법 (GoMobile)

### 1. xcframework 생성

아래 명령어를 사용하여 Go 코드를 iOS용 xcframework로 빌드합니다.

```bash
sudo gomobile bind -target=ios -o goSDK.xcframework
```

### 2. 에러 대응

아래와 같은 에러가 발생할 수 있습니다.
```
unable to import bind: no Go package in golang.org/x/mobile/bind
unable to import bind: no Go package in golang.org/x/mobile/bind/objc
```

```bash
sudo go get golang.org/x/mobile/bind/objc
```
OR

```bash
sudo go install golang.org/x/mobile/bind/objc
```

Go 모바일 프로젝트에서 iOS(Objective-C) 바인딩을 생성하기 위한 의존성 추가 명령어로, go.mod에 추가됩니다.

go.mod 파일 내부:
```
module gosdk

go 1.25.7

require golang.org/x/mobile ... // indirect
```

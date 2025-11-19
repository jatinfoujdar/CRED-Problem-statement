# NeoPOP

NeoPOP is CRED's inbuilt library for using NeoPOP components in your app.

## What really is NeoPOP?

[NeoPOP](https://cred.club/neopop) was created with one simple goal; to create the next generation of a beautiful, affirmative design system. NeoPOP stays true to everything that design at CRED stands for.

NeoPOP is built for [Android](https://github.com/CRED-CLUB/neopop-android), iOS, [Flutter](https://github.com/CRED-CLUB/neopop-flutter) and [Web](https://github.com/CRED-CLUB/neopop-web).

![Banner](https://i.imgur.com/1gN3wzy.jpg "Banner")

## Installation

### CocoaPods

NeoPOP is available through CocoaPods. To install it, add the following line to your Podfile:

```ruby
pod 'NeoPop'
```

### Swift Package Manager

Follow [this doc](https://developer.apple.com/documentation/swift_packages/adding_package_dependencies_to_your_app) to add a new dependency to your project. If your `Package.swift` is already set up, add this line to project dependencies:

```swift
dependencies: [
    .package(url: "https://github.com/CRED-CLUB/neopop-ios", from: "1.0.0")
]
```

## Requirements

- iOS 11.0+
- Swift 5.5+

## Usage

### PopView

`PopView` is a subclass of `UIView`, which can exhibit the NeoPOP effect.

The design of a `PopView` can be primarily classified with respect to the direction of viewing the `PopView`. Those are called the `EdgeDirection` of the `PopView`, which are:

- `topLeft`
- `topRight`
- `bottomLeft`
- `bottomRight`
- `top`
- `bottom`
- `left`
- `right`

`PopView.Model` holds the properties of a `PopView`, which help you customise the view based on your requirements. Example:

```swift
let model = PopView.Model(
    popEdgeDirection: .bottomRight,
    backgroundColor: UIColor.gray
)
```

Examples of drawing a `PopView` with different edge directions:

- `topLeft`

![topLeft](https://user-images.githubusercontent.com/72977449/175024211-4a36867f-d9c5-43d5-b52d-3c44c7b9a71b.png)

```swift
PopView.Model(
    popEdgeDirection: .topLeft,
    backgroundColor: UIColor.black,
    verticalEdgeColor: PopHelper.verticalEdgeColor(for: UIColor.green),
    horizontalEdgeColor: PopHelper.horizontalEdgeColor(for: UIColor.green)
)
```

- `topRight`

![topRight](https://user-images.githubusercontent.com/72977449/175024585-e60e63b7-8642-4827-b98f-35cfb6d4dc85.png)

```swift
PopView.Model(
    popEdgeDirection: .topRight,
    backgroundColor: UIColor.black,
    verticalEdgeColor: PopHelper.verticalEdgeColor(for: UIColor.green),
    horizontalEdgeColor: PopHelper.horizontalEdgeColor(for: UIColor.green)
)
```

- `bottomLeft`

![bottomLeft](https://user-images.githubusercontent.com/72977449/175024721-5ccb8763-0170-480c-92bf-567dd11f5654.png)

```swift
PopView.Model(
    popEdgeDirection: .bottomLeft,
    backgroundColor: UIColor.black,
    verticalEdgeColor: PopHelper.verticalEdgeColor(for: UIColor.green),
    horizontalEdgeColor: PopHelper.horizontalEdgeColor(for: UIColor.green)
)
```

- `bottomRight`

![bottomRight](https://user-images.githubusercontent.com/72977449/175024804-d7f7d8d3-106c-4014-a884-11c0771a6026.png)

```swift
PopView.Model(
    popEdgeDirection: .bottomRight,
    backgroundColor: UIColor.black,
    verticalEdgeColor: PopHelper.verticalEdgeColor(for: UIColor.green),
    horizontalEdgeColor: PopHelper.horizontalEdgeColor(for: UIColor.green)
)
```

More customisations can be achieved with the properties of `PopView.Model`.

#### `PopView.Model` initialiser arguments

| Attribute | Description | Value |
| --- | --- | --- |
| `neoPopEdgeDirection` | Direction of edge of the pop view. | `EdgeDirection` |
| `customEdgeVisibility` | Change the visibility of the available edges. | `EdgeVisibilityModel` |
| `customBorderVisibility` | Change the visibility of the border. | `EdgeVisibilityModel` |
| `edgeOffSet` | Depth of the edge. | `CGFloat` |
| `backgroundColor` | Background color of the view. | `UIColor` |
| `verticalEdgeColor` | Color of the vertical edge in the view (either left/right). Optional; derived from background color. | `UIColor` |
| `horizontalEdgeColor` | Color of the horizontal edge in the view (either top/bottom). Optional; derived from background color. | `UIColor` |
| `verticalBorderColors` | Color of the vertical edge borders (customisable for each side). | `EdgeColors` |
| `horizontalBorderColors` | Color of the horizontal edge borders (customisable for each side). | `EdgeColors` |
| `clipsToOffSetWidth` | Whether clipping needs to be done to the horizontal edge (with clipping position options). | `EdgeDirection` |
| `clipsToOffSetHeight` | Whether clipping needs to be done to the vertical edge (with clipping position options). | `EdgeDirection` |
| `delegate` | Delegate to handle callbacks; drawing path customisations can be achieved through this delegate. | `PopViewDrawable` |
| `modelIdentifier` | Identifier for model/view reference. | `String?` |
| `borderWidth` | Width for the border. | `CGFloat` |

#### Initialising a `PopView`

```swift
let model = PopView.Model(
    popEdgeDirection: .bottomRight,
    backgroundColor: UIColor.black
)

let popView = PopView(
    frame: CGRect(x: 0, y: 0, width: 100, height: 100),
    model: model
)
```

Apply NeoPOP effect on a `PopView`:

```swift
@IBOutlet private weak var popView: PopView!

let model = PopView.Model(
    popEdgeDirection: .bottomRight,
    backgroundColor: UIColor.black
)
popView.configurePopView(withModel: model)
```

There is also an extension on `UIView`, which enables applying the NeoPOP style to any existing `UIView`:

```swift
var view: UIView!
let model = PopView.Model(
    popEdgeDirection: .bottomRight,
    backgroundColor: UIColor.black
)
view.applyNeoPopStyle(model: model)
```

### Buttons

#### PopButton

![Configs](https://user-images.githubusercontent.com/9965653/173539706-fa521743-b214-4372-87dd-799d9b8b6c70.png)

The structure and behaviour of a `PopButton` mainly depend on two parameters: `EdgeDirection` and `PopButton.Position`.

`EdgeDirection` is the direction of viewing a 3-dimensional `PopButton` and includes:

- `topLeft`
- `topRight`
- `bottomLeft`
- `bottomRight`
- `top`
- `bottom`
- `left`
- `right`

All examples below use `.bottomRight`.

`PopButton.Position` corresponds to the button's placement in a 3-dimensional `PopView` (see the diagram in the original documentation). Positions include:

1. `topLeft`
2. `topEdge`
3. `topRight`
4. `leftEdge`
5. `center`
6. `rightEdge`
7. `bottomLeft`
8. `bottomEdge`
9. `bottomRight`

`PopButton.Model` holds the behavioural properties of a `PopButton`.

```swift
let model = PopButton.Model(
    position: .bottomRight,
    backgroundColor: UIColor.gray
)
```

This arrangement of buttons on different edges is achieved by changing only `PopButton.Position`. Refer to the [sample app](https://github.com/CRED-CLUB/neopop-ios/blob/80c7c906c129d99e7bb5eadc568913d7ea351f9d/NeoPopExamples/NeoPopExamples/Example%20Controllers/AdvancedButtonsViewController.swift#L83-L133) for usage details.

#### Popular Styles

- Elevated button

![Elevated](https://user-images.githubusercontent.com/9965653/172596228-1bcb92d0-d293-4290-ac38-b9a693a2fab2.png)

```swift
let elevatedButton = PopButton()
let model = PopButton.Model(
    position: .bottomRight,
    backgroundColor: UIColor.white
)
elevatedButton.configurePopButton(withModel: model)
```

- Flat button

![Flat](https://user-images.githubusercontent.com/9965653/172597180-63b4c386-9b7c-4211-a64c-a79892232481.png)

```swift
let flatButton = PopButton()
let model = PopButton.Model(
    position: .bottomRight,
    backgroundColor: .white,
    superViewColor: .black
)
flatButton.configurePopButton(withModel: model)
```

- Elevated stroke button

![Elevated Strokes](https://user-images.githubusercontent.com/9965653/172597473-630c86b9-574d-4f65-afeb-171c5ec147cc.png)

```swift
let elevatedStrokeButton = PopButton()
let model = PopButton.Model(
    position: .bottomRight,
    backgroundColor: .black,
    buttonFaceBorderColor: EdgeColors(color: UIColor.white),
    borderWidth: 0.31,
    edgeLength: 1.87,
    customEdgeColor: EdgeColors(
        left: nil,
        right: PopHelper.horizontalEdgeColor(for: UIColor.white),
        top: nil,
        bottom: PopHelper.verticalEdgeColor(for: UIColor.white)
    )
)
elevatedStrokeButton.configurePopButton(withModel: model)
```

- Flat stroke button

![Flat Strokes](https://user-images.githubusercontent.com/9965653/172597728-5830cc72-1d2a-4d52-8089-55fb61449996.png)

```swift
let flatStrokeButton = PopButton()
let model = PopButton.Model(
    position: .bottomRight,
    backgroundColor: UIColor.black,
    superViewColor: UIColor.black,
    buttonFaceBorderColor: EdgeColors(color: UIColor.white),
    borderWidth: 0.31,
    edgeLength: 1.87,
    customEdgeColor: EdgeColors(
        left: nil,
        right: PopHelper.horizontalEdgeColor(for: UIColor.white),
        top: nil,
        bottom: PopHelper.verticalEdgeColor(for: UIColor.white)
    )
)
flatStrokeButton.configurePopButton(withModel: model)
```

- Non-floating

![Non Floating](https://user-images.githubusercontent.com/9965653/172599904-75d12903-f490-47d6-b8df-39adc9ef058e.png)

```swift
let elevatedButton = PopButton()
let model = PopButton.Model(
    position: .bottom,
    backgroundColor: UIColor.white
)
elevatedButton.configurePopButton(withModel: model)
```

#### `PopButton.Model` initialiser arguments

| Attribute | Description | Value |
| --- | --- | --- |
| `direction` | Direction of the edges of the button. | `EdgeDirection` |
| `position` | Position of the button relative to the super `PopView`. | `PopButton.Position` |
| `backgroundColor` | Color of the button. | `UIColor` |
| `superViewColor` | Color of the NeoPOP container (`PopView` background). | `UIColor?` |
| `parentContainerBGColor` | Background color of the container view holding the `PopView`. | `UIColor?` |
| `buttonFaceBorderColor` | Border colors of the button's content face. | `EdgeColors?` |
| `borderColors` | Border colors of the button edges. | `PopButton.BorderModel?` |
| `borderWidth` | Width of the border. | `CGFloat` |
| `adjacentButtonAvailability` | Presence of another button close to the current button edges. | `AdjacentButtonAvailability` |
| `customEdgeColor` | Customise edge colors. | `EdgeColors?` |
| `edgeLength` | Depth of the edges. | `CGFloat` |
| `showStaticBaseEdges` | Whether to draw borders at the bottom edges of the button. | `Bool` |
| `shimmerStyle` | Shimmer configurations. | `ShimmerStyle?` |

#### Button content setup

`PopButton` content comprises an image view on the left, a label, and an image view on the right. Configure content with `PopButtonContainerView.Model`:

```swift
let contentModel = PopButtonContainerView.Model(
    attributedTitle: nil,
    leftImage: UIImage(named: "arrow"),
    leftImageScale: 3
)
popButton.configureButtonContent(withModel: contentModel)
```

For custom content, create any `UIView` conforming to `PopButtonCustomContainerDrawable`:

```swift
class ContainerNew: UIView, PopButtonCustomContainerDrawable {
    public let titleLabel: UILabel = {
        let view = UILabel()
        view.numberOfLines = 1
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    func updateOnStateChange(state: PopButton.State) {
        // Listen to button state changes here.
    }
}

let newContainer = ContainerNew()
newContainer.titleLabel.text = "Continue"
popButton.setCustomContainerView(newContainer)
```

### PopFloatingButton

`PopFloatingButton` is a pop button with shadow, exhibiting a floating effect.

![PopFloatingButton](https://user-images.githubusercontent.com/72977449/175023303-5344bcb4-b40c-481d-862b-77a63854ba96.gif)

```swift
let model = PopFloatingButton.Model(
    backgroundColor: UIColor.yellow,
    edgeWidth: 9,
    shimmerModel: PopShimmerModel(
        spacing: 10,
        lineColor1: UIColor.white,
        lineColor2: UIColor.white,
        lineWidth1: 16,
        lineWidth2: 35,
        duration: 2,
        delay: 5
    )
)

button.configureFloatingButton(withModel: model)

let contentModel = PopButtonContainerView.Model(
    attributedTitle: nil,
    rightImage: UIImage(named: "play_now_text"),
    rightImageScale: 4.81
)
button.configureButtonContent(withModel: contentModel)
button.startShimmerAnimation()
```

## Contributing

Pull requests are welcome! We would love help improving this library. Browse open issues for tasks, or open a new issue for feature requests or bugs.

## License

```
Copyright 2022 Dreamplug Technologies Private Limited

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```


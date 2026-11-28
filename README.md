# <img src="./docs/logo256.jpg" width="40" height="40" alt="skyRoute66 logo" style="vertical-align:middle"> SR66UILabel

#### An enhanced UILabel class for UIKit that automatically scales font size based on the label's width, height, shorter edge, or longer edge, adapting text size to dynamic layout changes and different screen sizes.

![Swift](https://img.shields.io/static/v1?label=Swift&message=6.0%20or%20above&color=%23FF4400&style=plastic)
![iOS](https://img.shields.io/static/v1?label=iOS&message=13.0%20or%20above&color=yellow&style=plastic)
![License](https://img.shields.io/static/v1?label=license&message=MIT&color=green&style=plastic)
![Category](https://img.shields.io/static/v1?label=category&message=User%20Interface&color=blue&style=plastic)

---

<img src="./docs/SR66UILabel.png" alt="SR66UILabel screenshot">

## VERSION HISTORY

| Version | Date | Description | Author |
| :--- | :--- | :--- | :--- |
| v1.0.0 | 2026-11-20 | Initial Swift Package Manager release | @harrisonkong |

## MINIMUM REQUIREMENTS

**Swift** 6.0 or above

**iOS** 13.0 or above

## DEPENDENCIES

- [SR66UIViewLengthCalculationBasis](https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis) - 1.0.0 or above
- [SR66UIViewUtilities](https://github.com/harrisonkong/SR66UIViewUtilities) - 1.0.0 or above

**Note:** **Swift Package Manager** will automatically resolve and install the required dependencies.

## WHAT IS IT?

`SR66UILabel` extends `UILabel` with automatic font scaling based on the dimensions of the label.

The font size can be calculated using:

- the width of the label
- the height of the label
- the shorter edge of the label
- the longer edge of the label

This is useful for labels whose size changes during layout, such as during device rotation, or when adapting the same interface to different screen sizes such as iPhone and iPad.

The following figures show the difference between a standard font size and automatic scaling:

<img src="./docs/Without-Scaling.jpg" width="294" height="252" alt="without font scaling screenshot"> <img src="./docs/With-Scaling.jpg" width="294" height="252" alt="with font scaling screenshot">

## INSTALLATION

### Swift Package Manager

In Xcode, select:

**File → Add Package Dependencies...**

Enter the Git repository URL:

```url
https://github.com/harrisonkong/SR66UILabel
```

Add the `SR66UILabel` package product to your application target.

Swift Package Manager will automatically resolve and include the packages required by `SR66UILabel`.

Import the package in source files that use it:

```swift
import SR66UILabel
```

## HOW TO USE IT

`SR66UILabel` can be used either in a Storyboard or programmatically.

### Storyboard / Interface Builder

1. Add a standard `UILabel` to your Storyboard.

2. Select the label and open the **Identity Inspector**.

3. Set the custom class and module to:

	```text
	Class:  SR66UILabel
	Module: SR66UILabel
	```

	<img src="./docs/Identity-Inspector.png" alt="Identity Inspector screenshot">

4. Open the **Attributes Inspector**. `SR66UILabel` provides three configurable properties.

	<img src="./docs/Attribute-Inspector.png" alt="Attributes Inspector screenshot">

	#### Auto Size Font
	
	Enables or disables automatic font scaling.
	
	#### Auto Size Font Basis
	
	Determines which dimension of the label is used to calculate the font size:
	
	- 1 = width
	- 2 = height
	- 3 = shorter edge
	- 4 = longer edge
	
		Negative values are treated as `1`.
	
		A value of `0` defaults to `3` (shorter edge).
	
		Values above `4` are treated as `4`.

	#### Auto Size Font Factor
	
	The selected dimension is divided by this value to determine the font size.
	
	For example, if the calculation basis is `height` and the factor is `2.0`:
	
	```text
	font size = label height / 2.0
	```
	
	Experiment with the factor to achieve the desired appearance.
	
	The label recalculates its font size whenever its layout changes, so its runtime appearance may differ from its appearance in Interface Builder if its dimensions change during layout.

### Programmatically

Create an instance of `SR66UILabel` and configure its scaling behavior:

```swift
import SR66UILabel

let myLabel = SR66UILabel()

myLabel.autoSizeFont = true
myLabel.fontBasis = .height
myLabel.autoSizeFontFactor = 2.0
```

The following calculation bases are available:

```swift
.width
.height
.shorterEdge
.longerEdge
.constant
```

For `SR66UILabel`, `.constant` disables automatic font size recalculation, retaining the current font size.

## KNOWN ISSUES

There are no known issues currently.

## LICENSE

`SR66UILabel` is available under the [MIT License](LICENSE).
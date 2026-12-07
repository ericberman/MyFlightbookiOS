/*
    MyFlightbook for iOS - provides native access to MyFlightbook
    pilot's logbook
 Copyright (C) 2017-2026 MyFlightbook, LLC
 
 This program is free software: you can redistribute it and/or modify
 it under the terms of the GNU General Public License as published by
 the Free Software Foundation, either version 3 of the License, or
 (at your option) any later version.
 
 This program is distributed in the hope that it will be useful,
 but WITHOUT ANY WARRANTY; without even the implied warranty of
 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 GNU General Public License for more details.
 
 You should have received a copy of the GNU General Public License
 along with this program.  If not, see <http://www.gnu.org/licenses/>.
 */
//
//  DatePicker.swift
//  MFBSample
//
//  Created by Eric Berman on 12/7/26.
//


// MARK: - DatePickerInputView
//  A self-sizing input view that hosts an inline (calendar) UIDatePicker.  Using a bare inline UIDatePicker as a
//  text field's inputView causes the system to mis-size it on re-presentation (extra top margin, clipped last row),
//  and measuring/resizing at presentation time makes the accessory bar jump.  So: measure once, up front, and
//  report a fixed intrinsic height.

public final class DatePickerInputView : UIInputView {
    public let picker : UIDatePicker
    private let height : CGFloat

    public init(picker dp : UIDatePicker) {
        picker = dp
        dp.preferredDatePickerStyle = .inline
        let w : CGFloat = 375
        let fit = dp.systemLayoutSizeFitting(CGSize(width: w, height: UIView.layoutFittingCompressedSize.height),
                                             withHorizontalFittingPriority: .required,
                                             verticalFittingPriority: .fittingSizeLevel).height
        height = max(ceil(fit), 360)
        super.init(frame: CGRect(x: 0, y: 0, width: w, height: height), inputViewStyle: .keyboard)
        allowsSelfSizing = true
        dp.removeFromSuperview()
        dp.translatesAutoresizingMaskIntoConstraints = false
        addSubview(dp)
        NSLayoutConstraint.activate([
            dp.topAnchor.constraint(equalTo: topAnchor),
            dp.leadingAnchor.constraint(equalTo: leadingAnchor),
            dp.trailingAnchor.constraint(equalTo: trailingAnchor),
            dp.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    public override var intrinsicContentSize: CGSize {
        CGSize(width: UIView.noIntrinsicMetric, height: height)
    }
}

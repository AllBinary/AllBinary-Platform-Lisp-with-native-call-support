;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TechnologyRTSInterfaceImageItem (ABCustomImageItem)
  ((f_rtsInterface :initform nil)
   (f_primitiveLongUtil :initform nil)
   (f_LEVEL :initform nil)
   (f_COST :initform nil)
   (f_DOLLAR :initform nil)
   (f_myFontProcessor :initform nil)
   (f_costString :initform nil)
   (f_costLength :initform 0)
   (f_levelString :initform nil)
   (f_levelLength :initform 0)
   (f_adjustedCostLabelY :initform 0)
   (f_adjustedCostX :initform 0)
   (f_adjustedCostY :initform 0)
   (f_adjustedLevelX :initform 0)
   (f_adjustedLevelY :initform 0)))

    
(defun TechnologyRTSInterfaceImageItem.jnew_6 (_label _img _layout _altText _basicColor _rtsInterface)
  (declare (ignorable _label _img _layout _altText _basicColor _rtsInterface))
  (let ((this (make-instance 'TechnologyRTSInterfaceImageItem)))
    (TechnologyRTSInterfaceImageItem.jinit_6 this _label _img _layout _altText _basicColor _rtsInterface)
    this))

(defun TechnologyRTSInterfaceImageItem.jinit_6 (this _label _img _layout _altText _basicColor _rtsInterface)
  (declare (ignorable this _label _img _layout _altText _basicColor _rtsInterface))
  (let ()
    (block jreturn
        (progn (JR.superInit "ABCustomImageItem" 6 this _label _img _layout _altText _basicColor 0)
    
    (setf (slot-value this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 10000))
    (setf (slot-value this 'f_LEVEL) "Level")
    (setf (slot-value this 'f_COST) "Cost")
    (setf (slot-value this 'f_DOLLAR) "$")
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_costString) (jm_getZeroCharArray_0 (CharArrayFactory.jm_getInstance_0)))
    
    (setf (slot-value this 'f_levelString) (jm_getZeroCharArray_0 (CharArrayFactory.jm_getInstance_0)))
    
    
    
    
    
     nil)
        (setf (slot-value this 'f_rtsInterface) _rtsInterface)
        (jm_update_0 this)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this TechnologyRTSInterfaceImageItem) _graphics)
  (declare (ignorable this _graphics))
  (let (_font _fontHeight _imageHeight _image)
  (declare (ignorable _font _fontHeight _imageHeight _image))
    (block jreturn
        (setf _font (jm_getFont_0 _graphics))
        (setf _fontHeight (jm_getHeight_0 _font))
        (setf _imageHeight 0)
        (setf _image (jm_getImage_0 this))
        (if (not (eq _image (NullImage.jstatic_NULL_IMAGE)))
            (progn
            (setf _imageHeight (jm_getHeight_0 _image))))
        (setf (slot-value this 'f_adjustedCostLabelY) (JR.i32 (- (JR.i32 (+ (JR.i32 (- (slot-value this 'f_yOffset))) _imageHeight)) (JR.i32 (* 3 _fontHeight)))))
        (setf (slot-value this 'f_adjustedCostY) (JR.i32 (- (JR.i32 (+ (JR.i32 (- (slot-value this 'f_yOffset))) _imageHeight)) (JR.i32 (* 2 _fontHeight)))))
        (setf (slot-value this 'f_adjustedCostX) (JR.i32 (+ 2 (JR.i32 (* (length (slot-value this 'f_DOLLAR)) (JR.i32 (- _fontHeight 1)))))))
        (setf (slot-value this 'f_adjustedLevelY) (JR.i32 (- (JR.i32 (+ (JR.i32 (- (slot-value this 'f_yOffset))) _imageHeight)) _fontHeight)))
        (setf (slot-value this 'f_adjustedLevelX) (JR.i32 (+ 2 (JR.i32 (* (length (slot-value this 'f_LEVEL)) (JR.i32 (- _fontHeight 1)))))))
        (setf (slot-value this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_getRtsInterface_0) (defgeneric jm_getRtsInterface_0 (this)))
(defmethod jm_getRtsInterface_0 ((this TechnologyRTSInterfaceImageItem))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_rtsInterface)))))

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this TechnologyRTSInterfaceImageItem))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_costString) (jm_getCharArray_1 (slot-value this 'f_primitiveLongUtil) (jm_getUpgradeCost_0 (jm_getRtsInterface_0 this))))
        (setf (slot-value this 'f_levelString) (jm_getCharArray_1 (slot-value this 'f_primitiveLongUtil) (jm_getLevel_0 (jm_getRtsInterface_0 this)))))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this TechnologyRTSInterfaceImageItem) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_xa)
  (declare (ignorable _xa))
    (block jreturn
        (jm_process_1 (slot-value this 'f_myFontProcessor) _graphics)
        (call-next-method this _graphics _x _y)
        (setf _xa (JR.i32 (+ _x 2)))
        (jm_drawString_4 _graphics (slot-value this 'f_COST) _xa (JR.i32 (+ _y (slot-value this 'f_adjustedCostLabelY))) 0)
        (jm_drawString_4 _graphics (slot-value this 'f_DOLLAR) _xa (JR.i32 (+ _y (slot-value this 'f_adjustedCostY))) 0)
        (jm_drawChars_6 _graphics (slot-value this 'f_costString) 0 (slot-value this 'f_costLength) (JR.i32 (+ _x (slot-value this 'f_adjustedCostX))) (JR.i32 (+ _y (slot-value this 'f_adjustedCostY))) 0)
        (jm_drawString_4 _graphics (slot-value this 'f_LEVEL) _xa (JR.i32 (+ _y (slot-value this 'f_adjustedLevelY))) 0)
        (jm_drawChars_6 _graphics (slot-value this 'f_levelString) 0 (slot-value this 'f_levelLength) (JR.i32 (+ _x (slot-value this 'f_adjustedLevelX))) (JR.i32 (+ _y (slot-value this 'f_adjustedLevelY))) 0))))
(JR.inheritStatics "TechnologyRTSInterfaceImageItem" "ABCustomImageItem")
(JR.inheritStatics "TechnologyRTSInterfaceImageItem" "UpdateMyFontInterface")


(JR.classPackage "TechnologyRTSInterfaceImageItem" "org.allbinary.game.layer")


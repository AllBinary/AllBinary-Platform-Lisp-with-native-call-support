;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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

(defclass SelectionHudPaintable (InitUpdatePaintable)
  ((f_y :initform 0)
   (f_primitiveLongUtil :initform nil)
   (f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_x :initform 0)
   (f_textX :initform 0)
   (f_imageX :initform 0)
   (f_basicColor :initform nil)
   (f_color :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_name :initform nil)
   (f_animationInterface :initform nil)
   (f_backgroundColor :initform 0)))

    
(defun SelectionHudPaintable.jnew_0 ()
  (let ((this (make-instance 'SelectionHudPaintable)))
    (SelectionHudPaintable.jinit_0 this)
    this))

(defun SelectionHudPaintable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "InitUpdatePaintable" 0 this)
    (setf (slot-value this 'f_y) (JR.i32 (+ (slot-value (CommonButtons.jm_getInstance_0) 'f_STANDARD_BUTTON_SIZE) 17)))
    
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (slot-value this 'f_updateMyFontProcessor))
    
    
    
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK))
    
    
    
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_animationInterface) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
    (setf (slot-value this 'f_backgroundColor) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREY)))
  (let ()
    (block jreturn
        (jm_update_0 this)
        (setf (slot-value this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 10000))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this SelectionHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let (_commonButtons _font)
  (declare (ignorable _commonButtons _font))
    (block jreturn
        (setf _commonButtons (CommonButtons.jm_getInstance_0))
        (setf _font (jm_getFont_0 _graphics))
        (jm_setHeight_1 this (JR.i32 (+ (slot-value _commonButtons 'f_STANDARD_BUTTON_SIZE) (jm_getHeight_0 _font))))
        (setf (slot-value this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let (_commonButtons _touchButtonLocationHelper _displayInfoSingleton)
  (declare (ignorable _commonButtons _touchButtonLocationHelper _displayInfoSingleton))
    (block jreturn
        (setf _commonButtons (CommonButtons.jm_getInstance_0))
        (setf _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
        (setf _displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
        (setf (slot-value this 'f_x) (JR.i32 (+ (slot-value _commonButtons 'f_STANDARD_BUTTON_SIZE) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper))))
        (setf (slot-value this 'f_textX) (JR.i32 (+ (jm_getX_0 this) 4)))
        (setf (slot-value this 'f_width) (JR.i32 (- (jm_getLastWidth_0 _displayInfoSingleton) (JR.i32 (* (jm_getX_0 this) 2)))))
        (setf (slot-value this 'f_imageX) (JR.i32 (- (JR.i32 (+ (jm_getWidth_0 this) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper))) 10)))
        (setf (slot-value this 'f_myFontProcessor) (slot-value this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (defgeneric jm_updateSelectionInfo_0 (this)))
(defmethod jm_updateSelectionInfo_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_updateInfo_0) (defgeneric jm_updateInfo_0 (this)))
(defmethod jm_updateInfo_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getPrimitiveLongUtil_0) (defgeneric jm_getPrimitiveLongUtil_0 (this)))
(defmethod jm_getPrimitiveLongUtil_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_primitiveLongUtil)))))

    
(unless (fboundp 'jm_setAnimationInterface_1) (defgeneric jm_setAnimationInterface_1 (this p1)))
(defmethod jm_setAnimationInterface_1 ((this SelectionHudPaintable) _animationInterface)
  (declare (ignorable this _animationInterface))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_animationInterface) _animationInterface))))

    
(unless (fboundp 'jm_getAnimationInterface_0) (defgeneric jm_getAnimationInterface_0 (this)))
(defmethod jm_getAnimationInterface_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_animationInterface)))))

    
(unless (fboundp 'jm_setName_1) (defgeneric jm_setName_1 (this p1)))
(defmethod jm_setName_1 ((this SelectionHudPaintable) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_name) _name))))

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_name)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (defgeneric jm_setBasicColorP_1 (this p1)))
(defmethod jm_setBasicColorP_1 ((this SelectionHudPaintable) _basicColor)
  (declare (ignorable this _basicColor))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_basicColor) _basicColor)
        (jm_setColor_1 this (jm_intValue_0 _basicColor)))))

    
(unless (fboundp 'jm_getBasicColorP_0) (defgeneric jm_getBasicColorP_0 (this)))
(defmethod jm_getBasicColorP_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_basicColor)))))

    
(unless (fboundp 'jm_setColor_1) (defgeneric jm_setColor_1 (this p1)))
(defmethod jm_setColor_1 ((this SelectionHudPaintable) _color)
  (declare (ignorable this _color))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_color) _color))))

    
(unless (fboundp 'jm_getColor_0) (defgeneric jm_getColor_0 (this)))
(defmethod jm_getColor_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_color)))))

    
(unless (fboundp 'jm_getWidth_0) (defgeneric jm_getWidth_0 (this)))
(defmethod jm_getWidth_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_width)))))

    
(unless (fboundp 'jm_setHeight_1) (defgeneric jm_setHeight_1 (this p1)))
(defmethod jm_setHeight_1 ((this SelectionHudPaintable) _height)
  (declare (ignorable this _height))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_height) _height))))

    
(unless (fboundp 'jm_getHeight_0) (defgeneric jm_getHeight_0 (this)))
(defmethod jm_getHeight_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_height)))))

    
(unless (fboundp 'jm_getX_0) (defgeneric jm_getX_0 (this)))
(defmethod jm_getX_0 ((this SelectionHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_x)))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this SelectionHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_process_1 (slot-value this 'f_myFontProcessor) _graphics)
        (jm_setColor_1 _graphics (slot-value this 'f_backgroundColor))
        (jm_drawRect_4 _graphics (jm_getX_0 this) (slot-value this 'f_y) (jm_getWidth_0 this) (jm_getHeight_0 this))
        (jm_setColor_1 _graphics (jm_getColor_0 this))
        (jm_drawString_4 _graphics (jm_getName_0 this) (slot-value this 'f_textX) (slot-value this 'f_y) 0))))
(JR.inheritStatics "SelectionHudPaintable" "InitUpdatePaintable")
(JR.inheritStatics "SelectionHudPaintable" "UpdateMyFontInterface")


(JR.classPackage "SelectionHudPaintable" "org.allbinary.game.layer")


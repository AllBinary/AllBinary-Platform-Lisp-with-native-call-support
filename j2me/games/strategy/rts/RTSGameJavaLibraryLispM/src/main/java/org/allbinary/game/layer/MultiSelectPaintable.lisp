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

(defclass MultiSelectPaintable (SelectionHudPaintable)
  ((f_rootNameList :initform nil)
   (f_totalCharArray :initform nil)
   (f_rootNamesString :initform nil)
   (f_TOTAL :initform nil)
   (f_backgroundColor :initform 0)
   (f_totalWidth :initform 0)
   (f_textLine2Y :initform 0)))

    
(defun MultiSelectPaintable.jnew_0 ()
  (let ((this (make-instance 'MultiSelectPaintable)))
    (MultiSelectPaintable.jinit_0 this)
    this))

(defun MultiSelectPaintable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "SelectionHudPaintable" 0 this)
    (setf (slot-value this 'f_rootNameList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_totalCharArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_CHAR_ARRAY))
    (setf (slot-value this 'f_rootNamesString) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_TOTAL) "Total Selected: ")
    (setf (slot-value this 'f_backgroundColor) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREY)))
    
    
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this MultiSelectPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
        (call-next-method this _graphics)
        (setf _font (jm_getFont_0 _graphics))
        (setf (slot-value this 'f_totalWidth) (jm_stringWidth_1 _font (slot-value this 'f_TOTAL)))
        (setf (slot-value this 'f_textLine2Y) (JR.i32 (+ (slot-value this 'f_y) (jm_getHeight_0 _font)))))))

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this MultiSelectPaintable) _list)
  (declare (ignorable this _list))
  (let (_size _rtsLayer _index _COMMA_SEP _stringBuffer _rootName)
  (declare (ignorable _size _rtsLayer _index _COMMA_SEP _stringBuffer _rootName))
    (block jreturn
        (jm_clear_0 this)
        (setf _size (jm_size_0 _list))
        (setf (slot-value this 'f_totalCharArray) (jm_getCharArray_1 (jm_getPrimitiveLongUtil_0 this) _size))
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _rtsLayer (jm_get_1 _list _index))
            (if (not (jm_contains_1 (slot-value this 'f_rootNameList) (jm_getRootName_0 _rtsLayer)))
                (progn
                (jm_add_1 (slot-value this 'f_rootNameList) (jm_getRootName_0 _rtsLayer)))))
                (setf _index (JR.i32 (- _index 1))))))
        (setf _COMMA_SEP (slot-value (CommonSeps.jm_getInstance_0) 'f_COMMA_SEP))
        (setf _stringBuffer (StringMaker.jnew_0))
        (progn
            (setf _index (JR.i32 (- (jm_size_0 (slot-value this 'f_rootNameList)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _rootName (jm_get_1 (slot-value this 'f_rootNameList) _index))
            (jm_append_1 _stringBuffer _rootName)
            (if (/= _index 0)
                (progn
                (jm_append_1 _stringBuffer _COMMA_SEP))))
                (setf _index (JR.i32 (- _index 1))))))
        (setf (slot-value this 'f_rootNamesString) (jm_toString_0 _stringBuffer)))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this MultiSelectPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (slot-value this 'f_rootNameList)))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this MultiSelectPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_setColor_1 _graphics (slot-value this 'f_backgroundColor))
        (jm_drawRect_4 _graphics (jm_getX_0 this) (slot-value this 'f_y) (jm_getWidth_0 this) (jm_getHeight_0 this))
        (jm_setColor_1 _graphics (jm_getColor_0 this))
        (jm_drawString_4 _graphics (slot-value this 'f_TOTAL) (slot-value this 'f_textX) (slot-value this 'f_y) 0)
        (jm_drawChars_6 _graphics (slot-value this 'f_totalCharArray) 0 (jm_getCurrentTotalDigits_0 (jm_getPrimitiveLongUtil_0 this)) (JR.i32 (+ (slot-value this 'f_textX) (slot-value this 'f_totalWidth))) (slot-value this 'f_y) 0)
        (jm_drawString_4 _graphics (slot-value this 'f_rootNamesString) (slot-value this 'f_textX) (slot-value this 'f_textLine2Y) 0))))
(JR.inheritStatics "MultiSelectPaintable" "SelectionHudPaintable")


(JR.classPackage "MultiSelectPaintable" "org.allbinary.game.layer")


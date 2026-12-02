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

(defclass RTSScrollSelectionFormFactory (JObject)
  ())

(defun RTSScrollSelectionFormFactory.jnew_0 ()
  (let ((this (make-instance 'RTSScrollSelectionFormFactory)))
    (RTSScrollSelectionFormFactory.jinit_0 this)
    this))

(defun RTSScrollSelectionFormFactory.jinit_0 (this)
  this)

    
(defun RTSScrollSelectionFormFactory.jm_getInstance_2 (_formLabel _items)
  (declare (ignorable _formLabel _items))
  (let (_basicColorFactory _touchButtonLocationHelper _displayInfo _menuX _width _menuRectangle)
  (declare (ignorable _basicColorFactory _touchButtonLocationHelper _displayInfo _menuX _width _menuRectangle))
    (block jreturn
        (setf _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
        (setf _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf _menuX (JR.i32 (+ (slot-value (CommonButtons.jm_getInstance_0) 'f_STANDARD_BUTTON_SIZE) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper))))
        (setf _width (JR.i32 (- (jm_getLastWidth_0 _displayInfo) (JR.i32 (* _menuX 2)))))
        (setf _menuRectangle (Rectangle.jnew_3 (jm_createXY_2 (PointFactory.jm_getInstance_0) _menuX 16) _width (slot-value (CommonButtons.jm_getInstance_0) 'f_STANDARD_BUTTON_SIZE)))
        (return-from jreturn (MultipleScrollSelectionHorizontalForm.jm_createForm_7 _formLabel _items _menuRectangle (slot-value (FormTypeFactory.jm_getInstance_0) 'f_HORIZONTAL_FORM) 0 (slot-value _basicColorFactory 'f_BLACK) (slot-value _basicColorFactory 'f_WHITE))))))


(JR.classPackage "RTSScrollSelectionFormFactory" "org.allbinary.game.layer")


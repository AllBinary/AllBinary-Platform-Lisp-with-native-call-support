;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2007 AllBinary 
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
;;;; package org.allbinary.input.motion.button

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TouchButtonsListBuilder (BaseTouchInput)
  ((f_baseTouchInputList :initform nil)))

(defun TouchButtonsListBuilder.jnew_0 ()
  (let ((this (make-instance 'TouchButtonsListBuilder)))
    (TouchButtonsListBuilder.jinit_0 this)
    this))

(defun TouchButtonsListBuilder.jinit_0 (this)
  (JR.superInit "BaseTouchInput" 0 this)
    (setf (slot-value this 'f_baseTouchInputList) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_addList_1) (defgeneric jm_addList_1 (this p1)))
(defmethod jm_addList_1 ((this TouchButtonsListBuilder) _list)
  (declare (ignorable this _list))
  (let (_size _baseTouchInput _index)
  (declare (ignorable _size _baseTouchInput _index))
    (block jreturn
        (setf _size (jm_size_0 (slot-value this 'f_baseTouchInputList)))
        (setf _baseTouchInput nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _baseTouchInput (jm_get_1 (slot-value this 'f_baseTouchInputList) _index))
            (jm_addAllList_1 _list (jm_getList_0 _baseTouchInput)))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_add_1) (defgeneric jm_add_1 (this p1)))
(defmethod jm_add_1 ((this TouchButtonsListBuilder) _baseTouchInput)
  (declare (ignorable this _baseTouchInput))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_baseTouchInputList) _baseTouchInput))))
(JR.inheritStatics "TouchButtonsListBuilder" "BaseTouchInput")


(JR.classPackage "TouchButtonsListBuilder" "org.allbinary.input.motion.button")


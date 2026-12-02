;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.image

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ChoiceGroupImageUtil (JObject)
  ())

(defvar ChoiceGroupImageUtil.jcell_instance :jnone)
(defun ChoiceGroupImageUtil.jstatic_instance ()
  (when (eq ChoiceGroupImageUtil.jcell_instance :jnone) (setf ChoiceGroupImageUtil.jcell_instance (ChoiceGroupImageUtil.jnew_0)))
  ChoiceGroupImageUtil.jcell_instance)
(defun (setf ChoiceGroupImageUtil.jstatic_instance) (value) (setf ChoiceGroupImageUtil.jcell_instance value))

(defun ChoiceGroupImageUtil.jnew_0 ()
  (let ((this (make-instance 'ChoiceGroupImageUtil)))
    (ChoiceGroupImageUtil.jinit_0 this)
    this))

(defun ChoiceGroupImageUtil.jinit_0 (this)
  this)

    
(defun ChoiceGroupImageUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ChoiceGroupImageUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this ChoiceGroupImageUtil))
  (declare (ignorable this))
  (let (_features _choiceGroupFactory _imageArray _preResourceImageUtil _size _index)
  (declare (ignorable _features _choiceGroupFactory _imageArray _preResourceImageUtil _size _index))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (setf _choiceGroupFactory (ChoiceGroupImageFactory.jm_getInstance_0))
        (setf _imageArray (jm_getImageArray_0 _choiceGroupFactory))
        (if (jm_isDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (setf _preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
            (setf _size (length _imageArray))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf (aref _imageArray _index) (jm_encapsulate_1 _preResourceImageUtil (aref _imageArray _index))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (jm_init_1 _choiceGroupFactory _imageArray))))))

    
;; Java overload update has the Lisp parameter classes of a later overload, which CLOS keeps

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this ChoiceGroupImageUtil) (_graphics t))
  (declare (ignorable this _graphics))
  (let (_features _choiceGroupFactory _imageArray _preResourceImageUtil _size _index)
  (declare (ignorable _features _choiceGroupFactory _imageArray _preResourceImageUtil _size _index))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (setf _choiceGroupFactory (ChoiceGroupImageFactory.jm_getInstance_0))
        (setf _imageArray (jm_getImageArray_0 _choiceGroupFactory))
        (if (jm_isDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (setf _preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
            (setf _size (length _imageArray))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (jm_update_2 _preResourceImageUtil _graphics (aref _imageArray _index)))
                    (setf _index (JR.i32 (+ _index 1))))))))
        (jm_init_1 _choiceGroupFactory _imageArray))))


(JR.classPackage "ChoiceGroupImageUtil" "org.allbinary.image")


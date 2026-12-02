;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form.item

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ABCustomImageItem (ABCustomItem)
  ((f_yOffset :initform 0)))

    
(defun ABCustomImageItem.jnew_6 (_label _image _layout _altText _basicColor _yOffset)
  (declare (ignorable _label _image _layout _altText _basicColor _yOffset))
  (let ((this (make-instance 'ABCustomImageItem)))
    (ABCustomImageItem.jinit_6 this _label _image _layout _altText _basicColor _yOffset)
    this))

(defun ABCustomImageItem.jinit_6 (this _label _image _layout _altText _basicColor _yOffset)
  (declare (ignorable this _label _image _layout _altText _basicColor _yOffset))
  (let ()
    (block jreturn
        (progn (JR.superInit "ABCustomItem" 3 this _label _basicColor _basicColor)
    (setf (slot-value this 'f_yOffset) 0) nil)))
  this)

    
(unless (fboundp 'jm_getImage_0) (defgeneric jm_getImage_0 (this)))
(defmethod jm_getImage_0 ((this ABCustomImageItem))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (NullImage.jstatic_NULL_IMAGE)))))
(JR.inheritStatics "ABCustomImageItem" "ABCustomItem")


(JR.classPackage "ABCustomImageItem" "org.allbinary.graphics.form.item")


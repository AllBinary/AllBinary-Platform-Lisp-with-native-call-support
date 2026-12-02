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
;;;; package org.allbinary.graphics.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass HorizontalFormProcessor (Processor)
  ((f_scrollCurrentSelectionForm :initform nil)))

    
(defun HorizontalFormProcessor.jnew_1 (_scrollCurrentSelectionForm)
  (declare (ignorable _scrollCurrentSelectionForm))
  (let ((this (make-instance 'HorizontalFormProcessor)))
    (HorizontalFormProcessor.jinit_1 this _scrollCurrentSelectionForm)
    this))

(defun HorizontalFormProcessor.jinit_1 (this _scrollCurrentSelectionForm)
  (declare (ignorable this _scrollCurrentSelectionForm))
  (JR.superInit "Processor" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_scrollCurrentSelectionForm) _scrollCurrentSelectionForm)))
  this)

    
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this HorizontalFormProcessor))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_processHorizontalForm_0 (slot-value this 'f_scrollCurrentSelectionForm))
        (setf (slot-value (slot-value this 'f_scrollCurrentSelectionForm) 'f_processor) (Processor.jm_getInstance_0)))))
(JR.inheritStatics "HorizontalFormProcessor" "Processor")


(JR.classPackage "HorizontalFormProcessor" "org.allbinary.graphics.form")


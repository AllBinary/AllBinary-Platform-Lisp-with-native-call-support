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

(defclass ScrollSelectionFormNoneFactory (JObject)
  ())

(defun ScrollSelectionFormNoneFactory.jnew_0 ()
  (let ((this (make-instance 'ScrollSelectionFormNoneFactory)))
    (ScrollSelectionFormNoneFactory.jinit_0 this)
    this))

(defun ScrollSelectionFormNoneFactory.jinit_0 (this)
  this)

    
(defun ScrollSelectionFormNoneFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ScrollSelectionForm.jm_getNullScrollSelectionFormHorizontal_0)))))


(JR.classPackage "ScrollSelectionFormNoneFactory" "org.allbinary.graphics.form")


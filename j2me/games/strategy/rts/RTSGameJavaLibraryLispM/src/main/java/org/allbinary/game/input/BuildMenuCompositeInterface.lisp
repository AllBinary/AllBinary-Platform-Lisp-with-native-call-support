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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BuildMenuCompositeInterface (JObject)
  ())

(defun BuildMenuCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'BuildMenuCompositeInterface)))
    (BuildMenuCompositeInterface.jinit_0 this)
    this))

(defun BuildMenuCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getCurrentScrollSelectionForm_0) (defgeneric jm_getCurrentScrollSelectionForm_0 (this)))
(defmethod jm_getCurrentScrollSelectionForm_0 ((this BuildMenuCompositeInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getCurrentScrollSelectionForm")))

    
(unless (fboundp 'jm_setCurrentScrollSelectionForm_1) (defgeneric jm_setCurrentScrollSelectionForm_1 (this p1)))
(defmethod jm_setCurrentScrollSelectionForm_1 ((this BuildMenuCompositeInterface) _currentScrollSelectionForm)
  (declare (ignorable this _currentScrollSelectionForm))
  (error (JR.newException "AbstractMethodError" "setCurrentScrollSelectionForm")))

    
(unless (fboundp 'jm_getBuildingScrollSelectionForm_0) (defgeneric jm_getBuildingScrollSelectionForm_0 (this)))
(defmethod jm_getBuildingScrollSelectionForm_0 ((this BuildMenuCompositeInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getBuildingScrollSelectionForm")))


(JR.classPackage "BuildMenuCompositeInterface" "org.allbinary.game.input")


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
;;;; package org.allbinary.game.displayable.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AllBinaryGameCanvasInterface (JObject)
  ())

(defun AllBinaryGameCanvasInterface.jnew_0 ()
  (let ((this (make-instance 'AllBinaryGameCanvasInterface)))
    (AllBinaryGameCanvasInterface.jinit_0 this)
    this))

(defun AllBinaryGameCanvasInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getLayerManager_0) (defgeneric jm_getLayerManager_0 (this)))
(defmethod jm_getLayerManager_0 ((this AllBinaryGameCanvasInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getLayerManager")))
(JR.inheritStatics "AllBinaryGameCanvasInterface" "DisplayableInterface")


(JR.classPackage "AllBinaryGameCanvasInterface" "org.allbinary.game.displayable.canvas")


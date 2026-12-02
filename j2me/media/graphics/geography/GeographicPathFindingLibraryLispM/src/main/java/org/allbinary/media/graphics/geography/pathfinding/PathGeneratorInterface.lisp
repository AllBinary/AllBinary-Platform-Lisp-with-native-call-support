;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathGeneratorInterface (JObject)
  ())

(defun PathGeneratorInterface.jnew_0 ()
  (let ((this (make-instance 'PathGeneratorInterface)))
    (PathGeneratorInterface.jinit_0 this)
    this))

(defun PathGeneratorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_createList_4) (defgeneric jm_createList_4 (this p1 p2 p3 p4)))
(defmethod jm_createList_4 ((this PathGeneratorInterface) _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths)
  (declare (ignorable this _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths))
  (error (JR.newException "AbstractMethodError" "createList")))


(JR.classPackage "PathGeneratorInterface" "org.allbinary.media.graphics.geography.pathfinding")


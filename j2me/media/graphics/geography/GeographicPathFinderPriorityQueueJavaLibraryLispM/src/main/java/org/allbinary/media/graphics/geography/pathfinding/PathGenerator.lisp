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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathGenerator (JObject)
  ())

(defvar PathGenerator.jcell_SINGLETON :jnone)
(defun PathGenerator.jstatic_SINGLETON ()
  (when (eq PathGenerator.jcell_SINGLETON :jnone) (setf PathGenerator.jcell_SINGLETON (PathGenerator.jnew_0)))
  PathGenerator.jcell_SINGLETON)
(defun (setf PathGenerator.jstatic_SINGLETON) (value) (setf PathGenerator.jcell_SINGLETON value))

    
(defun PathGenerator.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PathGenerator.jstatic_SINGLETON)))))

    
(defun PathGenerator.jnew_0 ()
  (let ((this (make-instance 'PathGenerator)))
    (PathGenerator.jinit_0 this)
    this))

(defun PathGenerator.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this PathGenerator) _geographicMapInterface _totalPaths)
  (declare (ignorable this _geographicMapInterface _totalPaths))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getInstanceNoCache_3) (defgeneric jm_getInstanceNoCache_3 (this p1 p2 p3)))
(defmethod jm_getInstanceNoCache_3 ((this PathGenerator) _geographicMapInterface _pathFindingInfo _totalPaths)
  (declare (ignorable this _geographicMapInterface _pathFindingInfo _totalPaths))
  (let (_geographicMapCellPositionBasicArrayList)
  (declare (ignorable _geographicMapCellPositionBasicArrayList))
    (block jreturn
        (setf _geographicMapCellPositionBasicArrayList (jm_create_3 this _geographicMapInterface _pathFindingInfo _totalPaths))
        (return-from jreturn _geographicMapCellPositionBasicArrayList))))

    
(unless (fboundp 'jm_createList_4) (defgeneric jm_createList_4 (this p1 p2 p3 p4)))
(defmethod jm_createList_4 ((this PathGenerator) _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths)
  (declare (ignorable this _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_create_3) (defgeneric jm_create_3 (this p1 p2 p3)))
(defmethod jm_create_3 ((this PathGenerator) _geographicMapInterface _pathFindingInfo _totalPaths)
  (declare (ignorable this _geographicMapInterface _pathFindingInfo _totalPaths))
  (let (_startPathFindingNodeList _endPathFindingNodeList _geographicPathFinderInterface _geographicMapCellPositionBasicArrayList)
  (declare (ignorable _startPathFindingNodeList _endPathFindingNodeList _geographicPathFinderInterface _geographicMapCellPositionBasicArrayList))
    (block jreturn
        (setf _startPathFindingNodeList (jm_getStartPathFindingNodeList_0 _pathFindingInfo))
        (setf _endPathFindingNodeList (jm_getEndPathFindingNodeList_0 _pathFindingInfo))
        (setf _geographicPathFinderInterface (jm_getPathFinder_0 _pathFindingInfo))
        (setf _geographicMapCellPositionBasicArrayList (jm_searchTotalPath_3 _geographicPathFinderInterface _startPathFindingNodeList _endPathFindingNodeList _totalPaths))
        (return-from jreturn _geographicMapCellPositionBasicArrayList))))

    
(unless (fboundp 'jm_createN_4) (defgeneric jm_createN_4 (this p1 p2 p3 p4)))
(defmethod jm_createN_4 ((this PathGenerator) _geographicMapInterface _pathFindingInfo _totalPaths _multipassState)
  (declare (ignorable this _geographicMapInterface _pathFindingInfo _totalPaths _multipassState))
  (let (_startPathFindingNodeList _endPathFindingNodeList _geographicPathFinderInterface _geographicMapCellPositionBasicArrayList)
  (declare (ignorable _startPathFindingNodeList _endPathFindingNodeList _geographicPathFinderInterface _geographicMapCellPositionBasicArrayList))
    (block jreturn
        (setf _startPathFindingNodeList (jm_getStartPathFindingNodeList_0 _pathFindingInfo))
        (setf _endPathFindingNodeList (jm_getEndPathFindingNodeList_0 _pathFindingInfo))
        (setf _geographicPathFinderInterface (jm_getPathFinder_0 _pathFindingInfo))
        (setf _geographicMapCellPositionBasicArrayList (jm_searchTotalPathN_4 _geographicPathFinderInterface _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState))
        (return-from jreturn _geographicMapCellPositionBasicArrayList))))

    
(unless (fboundp 'jm_isValid_2) (defgeneric jm_isValid_2 (this p1 p2)))
(defmethod jm_isValid_2 ((this PathGenerator) _pathList _geographicMapCellHistory)
  (declare (ignorable this _pathList _geographicMapCellHistory))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "PathGenerator" "PathGeneratorInterface")


(JR.classPackage "PathGenerator" "org.allbinary.media.graphics.geography.pathfinding")


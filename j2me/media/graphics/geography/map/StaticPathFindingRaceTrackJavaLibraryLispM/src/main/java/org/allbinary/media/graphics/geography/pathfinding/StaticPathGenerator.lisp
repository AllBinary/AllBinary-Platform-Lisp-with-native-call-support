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

(defclass StaticPathGenerator (JObject)
  ((f_logUtil :initform nil)
   (f_basicArrayListUtil :initform nil)))

    
(defun StaticPathGenerator.jnew_0 ()
  (let ((this (make-instance 'StaticPathGenerator)))
    (StaticPathGenerator.jinit_0 this)
    this))

(defun StaticPathGenerator.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
  (let ()
    (block jreturn
        (PreLogUtil.jm_put_3 "Using Static Path Finding" this (slot-value (CommonStrings.jm_getInstance_0) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this StaticPathGenerator) _geographicMapInterface _totalPaths)
  (declare (ignorable this _geographicMapInterface _totalPaths))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2) (defgeneric jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2 (this p1 p2)))
(defmethod jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2 ((this StaticPathGenerator) _geographicMapCellPositionFactory _pathList)
  (declare (ignorable this _geographicMapCellPositionFactory _pathList))
  (let (_list _size _basicGeographicMapCellPosition _geographicMapCellPosition _index)
  (declare (ignorable _list _size _basicGeographicMapCellPosition _geographicMapCellPosition _index))
    (block jreturn
        (setf _list (BasicArrayListD.jnew_0))
        (setf _size (jm_size_0 _pathList))
        (setf _basicGeographicMapCellPosition nil)
        (setf _geographicMapCellPosition nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _basicGeographicMapCellPosition (jm_get_1 _pathList _index))
            (setf _geographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory (jm_getColumn_0 _basicGeographicMapCellPosition) (jm_getRow_0 _basicGeographicMapCellPosition)))
            (jm_add_1 _list _geographicMapCellPosition))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _list))))

    
(unless (fboundp 'jm_createList_4) (defgeneric jm_createList_4 (this p1 p2 p3 p4)))
(defmethod jm_createList_4 ((this StaticPathGenerator) _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths)
  (declare (ignorable this _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths))
  (let (_commonStrings _pathCacheFactory _mapIdInteger _list _smallIntegerSingletonFactory _geographicMapCellPositionFactory _id _basicList _size _pathList _index)
  (declare (ignorable _commonStrings _pathCacheFactory _mapIdInteger _list _smallIntegerSingletonFactory _geographicMapCellPositionFactory _id _basicList _size _pathList _index))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (handler-case (progn
            (setf _pathCacheFactory (PathCacheFactory.jm_getInstance_0))
            (setf _mapIdInteger (jm_getDataId_0 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface)))
            (setf _list (jm_getOrCreate_1 _pathCacheFactory _mapIdInteger))
            (if (eq _list (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil)))
                (progn
                (setf _list (BasicArrayListD.jnew_0))
                (setf _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
                (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
                (setf _id (JR.i32 (+ (slot-value (PathData.jm_getInstance_0) 'f_OFFSET) (jm_intValue_0 _mapIdInteger))))
                (setf _basicList (jm_getOrCreate_1 _pathCacheFactory (jm_getAt_1 _smallIntegerSingletonFactory _id)))
                (setf _size (jm_size_0 _basicList))
                (setf _pathList nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (< _index _size) do
                        (block jcontinue
                    (setf _pathList (jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2 this _geographicMapCellPositionFactory (jm_get_1 _basicList _index)))
                    (jm_add_1 _list _pathList))
                        (setf _index (JR.i32 (+ _index 1))))))
                (jm_add_2 _pathCacheFactory _mapIdInteger _list)
                (jm_remove_1 _pathCacheFactory (jm_getAt_1 _smallIntegerSingletonFactory _id))))
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Using Cached Path(s): ") (jm_toString_1 (StringUtil.jm_getInstance_0) _list))) this (slot-value _commonStrings 'f_GET_INSTANCE))
            (return-from jreturn _list))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_GET_INSTANCE) _e)
            (return-from jreturn (BasicArrayListD.jnew_0))))))))
(JR.inheritStatics "StaticPathGenerator" "PathGeneratorInterface")


(JR.classPackage "StaticPathGenerator" "org.allbinary.media.graphics.geography.pathfinding")


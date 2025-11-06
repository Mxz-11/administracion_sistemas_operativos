# $1 = source_dir
# $2 = destination_dir
# $3 = backup_level

backup() {
    source_dir="$1"
    destination_dir="$2"
    backup_level="$3"
    tar_name="backup_${backup_level}_$(date +%Y%m%d_%H%M%S).tgz" # INCLUIR LA FECHA PARA QUE EL NOMBRE SEA ÚNICO
    snapshot_file="$destination_dir/snapshot_${backup_level}.snar"

    # FULL BACKUP (level 0)
    if [ "$backup_level" -eq 0 ]; then
        echo "Performing full backup (level 0)"
        rm -f "$snapshot_file"
    else
        local previous_snapshot="$destination_dir/snapshot_$(($backup_level - 1)).snar"
        if [ -f "$previous_snapshot" ]; then
            cp "$previous_snapshot" "$snapshot_file"
            echo "Warning: Previous snapshot $previous_snapshot not found. Starting a fresh incremental backup."
            rm -f "$snapshot_file"
        else
        fi
    fi

    # CREAR EL BACKUP
    echo "Creating backup: $destination_dir/$tar_name"
    tar cz --listed-incremental="$snapshot_file" -f "$destination_dir/$tar_name" "$source_dir"

    # COMPROBAR QUE EL TAR HAYA FUNCIONADO
    if [ $? -eq 0 ]; then
        echo "Backup completed successfully: $destination_dir/$tar_name"
    else
        echo "Error: Backup failed."
        exit 1
    fi
}

# generic_backup /path/to/source /path/to/destination 1
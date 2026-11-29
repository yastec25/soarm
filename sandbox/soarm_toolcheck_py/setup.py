from setuptools import find_packages, setup

package_name = 'soarm_toolcheck_py'

setup(
    name=package_name,
    version='0.0.1',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages', ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='dev',
    maintainer_email='dev@example.com',
    description='Throwaway Python toolchain check: logs strings received on /toolcheck.',
    license='Apache-2.0',
    entry_points={
        'console_scripts': [
            'listener = soarm_toolcheck_py.listener:main',
        ],
    },
)

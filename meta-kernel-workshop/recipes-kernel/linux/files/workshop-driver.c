#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/init.h>

static int __init workshop_init(void)
{
	pr_info("Workshop driver loaded\n");
	return 0;
}

static void __exit workshop_exit(void)
{
	pr_info("Workshop driver unloaded\n");
}

module_init(workshop_init);
module_exit(workshop_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Workshop Demo Driver");
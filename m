Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634320;
	b=Ayq2zy0cqKw0cbxAEfmDoamWanb849hfq2+9g/Ob8e3qqugUCTJxyGoJBpBpA1S4EQLZ
	 AQVfcALpr0dhJWkrf8Mnp2EixQcYvpDANhDHMYoGV4yIOBBt0RAuieG11u+OWwnkO/vjR
	 B/EUZo+T/57ow79dKVJQiCwsc2Z1ZHcx5XQMsFrng9Wf5F4dtwGXmlCsV1FsC2mx7jB02
	 Gwf+PyNwl7+2wIfV9SnYcdFfv63aXdhbVz+mgZ4hrWBr5hFLl35CwQg4NBR+Xfm8lGzNv
	 1kmvMKNVwYoa6bdPrXYnYoOzVWvWFQq3LU5rfuXZM5IVVSMocmsEu1dBRVC2xvkeXuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634320;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hXG4ES17qUvbx4M1kiO2f5AkpBcpoOcLgzCQwjGxSnA=;
	b=OkG3FyxGUhZ5QNh0AYOAOXIL2KYchyySuPzz0TAbzEZ5DpiFP2Yak7ezHdY4S8C05zqd
	 gOJJVL76X3Fh5PN7J1ZIEwuNex9A60WJsziOaeXCsn2g+jsxJVCYDgCFGyt2lt7dzdW2l
	 PV8igdffgaHLRGF9kEOnWFUh2rFiAdxZ5LvtaPRbqhAPbCPbhSdNbfaF5uvqSCMQBkoFp
	 YmuVKwC6q6lBC7/zi0NkZtNgMItbJOq7YGwi8yvBD3MWszarNIleTYMEqfV+V2L+/240/
	 FTb+o/pVkyvOXzxh+4T4PBWGOhwMMl5Sv+1ZFFUXOcTkGTrvPSYcH+qNhr0ukikdQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O+lgnRlS;
	arc=none smtp.remote-ip=95.215.58.62
Received: from mta1.migadu.com (out-62.mta1.migadu.com [95.215.58.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45040606A32F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45040606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O+lgnRlS
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BgzPOG2BP7wfvc8HFepk321qeRhE1SQIuFv/JoWTcxg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634317; v=1; x=1797239117;
 b=O+lgnRlSCuK7lEoKI0Rv2E/oFG6qHPMwxNR9gWPH+RqyHa+rbJDXW03OMseO8wU+Jt9TGPcb
 KKda+SMabmNOUoPEzHaIsM99H+SMAvChTTGtX4W7pQlEg108uk1tPsE+lU2Fq8TTTBBuuWaEGOR
 ZjjOxA2cm+R++1EzO9WQQ4Uk=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f17e1cd8aea40ea2;
	Mon, 07 Dec 2026 09:05:16 +0000
X-Mizu-Trace-ID: f17e1cd8aea40ea2
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 17:05:08 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, andrew+netdev@lunn.ch,
	rahul.priolkar@asu.edu
Subject: Re: [PATCH net] netdevsim: Fix race when toggling psample
Message-ID: <axZ2xOcTW0PMFTYl@fedora>
References: <20261206163029.238173-1-idosch@nvidia.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206163029.238173-1-idosch@nvidia.com>

On Sun, Dec 06, 2026 at 06:30:29PM +0200, Ido Schimmel wrote:
> Nothing serializes writes to the psample "enable" debugfs file. Two
> concurrent writers can both pass the is_active check and either take two
> references on the psample group or drop the reference twice. The latter
> results in a use-after-free [1] when the group is still in use by
> others.
> 
> Fix by serializing enable / disable operations with a dedicated mutex.
> The devlink instance lock cannot be used as the debugfs files are
> removed while it is held.
> 
> [1]
> BUG: KASAN: slab-use-after-free in psample_sample_packet (net/psample/psample.c:380)
> Read of size 8 at addr ffff888100d60550 by task kworker/1:1/63
> 
> Workqueue: events nsim_dev_psample_report_work
> Call Trace:
> <TASK>
> dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> print_address_description.constprop.0 (mm/kasan/report.c:378)
> print_report (mm/kasan/report.c:482)
> kasan_report (mm/kasan/report.c:595)
> psample_sample_packet (net/psample/psample.c:380)
> nsim_dev_psample_report_work (drivers/net/netdevsim/psample.c:125)
> process_one_work (kernel/workqueue.c:3497)
> worker_thread (kernel/workqueue.c:3580 kernel/workqueue.c:3661)
> kthread (kernel/kthread.c:436)
> ret_from_fork (arch/x86/kernel/process.c:158)
> ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
> </TASK>
> 
> [...]
> 
> Last potentially related work creation:
> kasan_save_stack (mm/kasan/common.c:57)
> __kasan_record_aux_stack (mm/kasan/generic.c:561)
> kvfree_call_rcu (mm/slab_common.c:2061)
> psample_group_put (net/psample/psample.c:162 net/psample/psample.c:209)
> nsim_dev_psample_enable_write (drivers/net/netdevsim/psample.c:166 drivers/net/netdevsim/psample.c:186)
> full_proxy_write (fs/debugfs/file.c:389)
> vfs_write (fs/read_write.c:665)
> ksys_write (fs/read_write.c:719)
> do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
> entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> 
> Fixes: a8700c3dd0a4 ("netdevsim: Add dummy psample implementation")
> Reported-by: Rahul Priolkar <rahul.priolkar@asu.edu>
> Closes: https://lore.kernel.org/netdev/6b119c46.be2e0958.18ba9b.19f8@mx.google.com/
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>
> ---
>  drivers/net/netdevsim/psample.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/net/netdevsim/psample.c b/drivers/net/netdevsim/psample.c
> index 1e71c3da4def..7b1bf922c429 100644
> --- a/drivers/net/netdevsim/psample.c
> +++ b/drivers/net/netdevsim/psample.c
> @@ -6,6 +6,7 @@
>  #include <linux/etherdevice.h>
>  #include <linux/inet.h>
>  #include <linux/kernel.h>
> +#include <linux/mutex.h>
>  #include <linux/random.h>
>  #include <linux/slab.h>
>  #include <net/devlink.h>
> @@ -24,6 +25,7 @@ struct nsim_dev_psample {
>  	struct delayed_work psample_dw;
>  	struct dentry *ddir;
>  	struct psample_group *group;
> +	struct mutex lock; /* protects is_active and group */
>  	u32 rate;
>  	u32 group_num;
>  	u32 trunc_size;
> @@ -180,10 +182,12 @@ static ssize_t nsim_dev_psample_enable_write(struct file *file,
>  	if (err)
>  		return err;
>  
> +	mutex_lock(&nsim_dev->psample->lock);
>  	if (enable)
>  		err = nsim_dev_psample_enable(nsim_dev);
>  	else
>  		err = nsim_dev_psample_disable(nsim_dev);
> +	mutex_unlock(&nsim_dev->psample->lock);
>  
>  	return err ? err : count;
>  }
> @@ -205,6 +209,7 @@ int nsim_dev_psample_init(struct nsim_dev *nsim_dev)
>  		return -ENOMEM;
>  	nsim_dev->psample = psample;
>  
> +	mutex_init(&psample->lock);
>  	INIT_DELAYED_WORK(&psample->psample_dw, nsim_dev_psample_report_work);
>  
>  	psample->ddir = debugfs_create_dir("psample", nsim_dev->ddir);
> @@ -250,6 +255,7 @@ int nsim_dev_psample_init(struct nsim_dev *nsim_dev)
>  	return 0;
>  
>  err_psample_free:
> +	mutex_destroy(&psample->lock);
>  	kfree(nsim_dev->psample);
>  	return err;
>  }
> @@ -261,5 +267,6 @@ void nsim_dev_psample_exit(struct nsim_dev *nsim_dev)
>  		cancel_delayed_work_sync(&nsim_dev->psample->psample_dw);
>  		psample_group_put(nsim_dev->psample->group);
>  	}
> +	mutex_destroy(&nsim_dev->psample->lock);
>  	kfree(nsim_dev->psample);
>  }
> -- 
> 2.56.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>

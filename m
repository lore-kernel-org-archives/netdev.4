Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470633;
	b=dAPnIuzm/QJ+OEkpqDTRXfFjtfu2WwKxwhWS+NL3Wt1OIRq0d970vTNuhT+77y/8sUdb
	 laST62FHfr8KG0Aw7YNkK8qi7An1S8NJV0elfVnMgjKLwuG+J53cPid44g6RZUaXgrAkN
	 fohjTOVuQIH1IvzP9N75a3Y9az87YGsRIkbS9OHdlxay2QzkeKNTaO+rvobqpm+SOmanj
	 MUNdPsla3B9MtWv2zpeVxeWwdtcdne9ApEnYRumR0xR/gu0TXYQU7VeGy96++oEbB79xc
	 s7ve4Ygnk6bn31mQBigGtsiIXZ1dhJlF19uJS37miZ4ab1fvCa43FX+Rc86IpPkfVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Hvh/5+BWSi8LeIItOb47LhU1B+OxG+qjZXsMjFiZeDw=;
	b=zATYDs1iSH9ABKFU4OdTOeRqz6msoFoXMDK93RQp+IJlb1yhbouROjCjz5id/9JbjB8V
	 G+swhdjxeAb8lFG07uZX4zb+xBAadeQ636H42JH5fRFyHA4zYZ7s6bpvhS3ee16xwGBOj
	 yxpQRa7SlQ07JqM3WFJ7Be3HB1L39bstVRk7QQPO9KBZB96EqNf87DnxgsftkLJ7Sgt70
	 xfc1LrvXOWbg9Ff+Ri+XKWj4JwYeQs+6MQoQF5Jwag5F2Y4yHODsGwHwRXWmwQc7ddNpy
	 PdKviU36p8PjzeOVno3uO8yn15XrmcIo1r3t6EG2A5yvyNCXAhURfMlVhFBbUMDZggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ezkTfalY;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2347606A324
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2347606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ezkTfalY
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921246186bfso2734756d6.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470632; x=1798075432; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hvh/5+BWSi8LeIItOb47LhU1B+OxG+qjZXsMjFiZeDw=;
        b=ezkTfalYNnSsyh8Arob7uJyd8qA1VLacLbTkYHtqgeJ1Wy8068/w5gb03AMxj5MfwM
         +pTsi52fMW+cQzdPtFliztV0ZKE7Tt3GG4cRGqQ1QfXtKq3piV6NI3gxKO8PEUFQAddT
         re51Dbr8eR/SNZJbSiMiCVaf+EDH8A1hQowpVCG6cYA7wGZFJileBJtthrBL55qnxyFv
         oZgj7QQ/2OuX128v96cY15heWwbsjqRaQMvUiwJTkSXzXzWII8S3HQQOq/TMBvBcWSWe
         kHZduu1NanChW3TytiiqPk9H5bNH2kl16+b4lMi7UTID+/okJrFHk4p2RIz5awhFGH9J
         z6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470632; x=1798075432;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hvh/5+BWSi8LeIItOb47LhU1B+OxG+qjZXsMjFiZeDw=;
        b=wJHIpQo7JSnUde6Fv87IYXFfqy20KUKJAFz0wVlDktQtA0ZLYWeG2u3T+NqOfeeEwq
         tq82hmTwifUbiHFVRNLljSVm2zdp0XMqoBNt/AZEsc2fAmt1pRk5Wz0PvjvCyFclkAhQ
         5mLUzZh/iXuNPs0e/V7tnCgrt331PY1J/9x/Ow8tLsIWGkX+smX19ZlzSmRdJqeUUlMy
         K9efsQSWexTZI1lw9FpvBbd9PiO2/2TjTm0n3lWcWQ9X3+qRXObjEl+/K/GbqNeBEFc1
         aKJ31dOKKVeO/qUjmewR0rXHh5Msk3Cbe3qkCihO6a9hMmJZUP5scA0qFJC4Xwc+hxYW
         Hgag==
X-Forwarded-Encrypted: i=1; AL+hErG1EWPNxiPzjpJmDRGufnqWi/rlndKCwAJ8a0bW87okW4OgG+lVD2kbWbpp2E5e+LtA3Uvqb8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGayXQ5IzAjEstPF+O+KvpryZ7UgRhJotbp4SgBsesbSOoDkC7x
	N49exYvOgSRf2LsHnxfguToVe+/l6onzXCu2nT2PKkU6pKGQoexwmAxkXvaxhI+ytWnBwleouDP
	K2OHuF87e7Q==
X-Received: from qvbeo11.prod.google.com ([2002:ad4:594b:0:b0:923:fcc4:3470])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:858a:20b0:921:2a6:c6d9
 with SMTP id 6a1803df08f44-92453391033mr4343536d6.51.1797470631460; Wed, 16
 Dec 2026 17:23:51 -0800 (PST)
Date: Wed, 16 Dec 2026 20:23:50 -0500
In-Reply-To: <20261209-sched-tfilter-v2b-v2-1-987a05c47ded@certik.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209-sched-tfilter-v2b-v2-1-987a05c47ded@certik.com>
Message-ID: <willemb.3273617b2cbc3@google.com>
Subject: Re: [PATCH net v2] net/sched: reject a filter action reservation held
 by the current task
From: Willem de Bruijn <willemb@google.com>
To: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>, netdev@vger.kernel.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, marcelo.leitner@gmail.com, vladbu@mellanox.com, 
	druth@chromium.org
Content-Type: text/plain; charset="utf-8"

Dickson Wu via B4 Relay wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> A filter request can reserve an action index and name the same kind and
> index again before the request commits. The second action sees an EBUSY
> placeholder and returns EAGAIN. Filter replay rebuilds the same request
> indefinitely.
> 
> Track the task that owns each pending action reservation. Return a
> permanent error with extack when that task encounters its own placeholder.
> Keep EAGAIN for reservations held by other tasks, so transient contention
> can still replay. This also replaces the v1 replay cap, which could fail
> valid requests under contention.
> 
> A reproducer is available on request.
> 
> Fixes: d864319871b0 ("net/sched: act_api: fix possible infinite loop in tcf_idr_check_alloc()")
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>
> ---
> Changes in v2:
> - Detect a reservation held by the executing task and return EEXIST with
>   extack, addressing Sashiko's deterministic-collision finding.
> - Keep unlimited replay for reservations held by other tasks, addressing
>   Sashiko's transient-contention finding.
> - Correct Fixes to d864319871b0 as Sashiko suggested.
> - v1: https://lore.kernel.org/r/20261205-sched-tfilter3-v1-1-ec7237e72988@certik.com
> 
> Tested: W=1 x86_64 and i386 builds of act_api.o, act_gact.o and
> cls_matchall.o had zero warnings on base and v2. Strict checkpatch
> found no issues. In KVM, the original flower request hung on base and
> returned EEXIST with extack on v2. A matchall collision showed the
> same result. Distinct indices, concurrent requests and 50 action
> teardown cycles completed on both. Matched gact/matchall tdc: 52 passes
> and no failures on both; four selected flower cases also passed on
> both. The v2 guest booted and shut down normally.
> 
> This was found and the fix prepared with AI coding tools (OpenAI Codex
> agents, with review by Claude). I went over the analysis, the review
> and the patch before signing off.
> 
>  include/net/act_api.h |  3 +++
>  net/sched/act_api.c   | 39 ++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 41 insertions(+), 1 deletion(-)
> 
> diff --git a/include/net/act_api.h b/include/net/act_api.h
> index fd03f6319..59b7f5c99 100644
> --- a/include/net/act_api.h
> +++ b/include/net/act_api.h
> @@ -7,6 +7,7 @@
>  */
>  
>  #include <linux/refcount.h>
> +#include <linux/xarray.h>
>  #include <net/flow_offload.h>
>  #include <net/sch_generic.h>
>  #include <net/pkt_sched.h>
> @@ -16,6 +17,7 @@
>  struct tcf_idrinfo {
>  	struct mutex	lock;
>  	struct idr	action_idr;
> +	struct xarray	pending_owners;
>  	struct net	*net;
>  };
>  
> @@ -168,6 +170,7 @@ int tc_action_net_init(struct net *net, struct tc_action_net *tn,
>  	tn->idrinfo->net = net;
>  	mutex_init(&tn->idrinfo->lock);
>  	idr_init(&tn->idrinfo->action_idr);
> +	xa_init(&tn->idrinfo->pending_owners);
>  	return err;
>  }
>  
> diff --git a/net/sched/act_api.c b/net/sched/act_api.c
> index e142d33dc..da1c1e287 100644
> --- a/net/sched/act_api.c
> +++ b/net/sched/act_api.c
> @@ -15,6 +15,7 @@
>  #include <linux/kmod.h>
>  #include <linux/err.h>
>  #include <linux/module.h>
> +#include <linux/sched/task.h>
>  #include <net/net_namespace.h>
>  #include <net/sock.h>
>  #include <net/sch_generic.h>
> @@ -366,6 +367,15 @@ static void tcf_action_cleanup(struct tc_action *p)
>  	free_tcf(p);
>  }
>  
> +static void tcf_idr_release_owner(struct tcf_idrinfo *idrinfo, u32 index)
> +{
> +	struct task_struct *owner;
> +
> +	owner = xa_erase(&idrinfo->pending_owners, index);
> +	if (owner)
> +		put_task_struct(owner);
> +}
> +
>  static int __tcf_action_put(struct tc_action *p, bool bind)
>  {
>  	struct tcf_idrinfo *idrinfo = p->idrinfo;
> @@ -375,6 +385,7 @@ static int __tcf_action_put(struct tc_action *p, bool bind)
>  		atomic_dec(&p->tcfa_bindcnt);
>  	if (refcount_dec_and_test(&p->tcfa_refcnt)) {
>  		idr_remove(&idrinfo->action_idr, p->tcfa_index);
> +		tcf_idr_release_owner(idrinfo, p->tcfa_index);
>  		mutex_unlock(&idrinfo->lock);
>  
>  		tcf_action_cleanup(p);
> @@ -875,6 +886,7 @@ void tcf_idr_cleanup(struct tc_action_net *tn, u32 index)
>  	mutex_lock(&idrinfo->lock);
>  	/* Remove ERR_PTR(-EBUSY) allocated by tcf_idr_check_alloc */
>  	WARN_ON(!IS_ERR(idr_remove(&idrinfo->action_idr, index)));
> +	tcf_idr_release_owner(idrinfo, index);
>  	mutex_unlock(&idrinfo->lock);
>  }
>  EXPORT_SYMBOL(tcf_idr_cleanup);
> @@ -893,6 +905,7 @@ int tcf_idr_check_alloc(struct tc_action_net *tn, u32 *index,
>  {
>  	struct tcf_idrinfo *idrinfo = tn->idrinfo;
>  	struct tc_action *p;
> +	struct task_struct *owner;
>  	int ret;
>  	u32 max;
>  
> @@ -904,8 +917,9 @@ int tcf_idr_check_alloc(struct tc_action_net *tn, u32 *index,
>  			/* This means that another process allocated
>  			 * index but did not assign the pointer yet.
>  			 */
> +			owner = xa_load(&idrinfo->pending_owners, *index);
>  			rcu_read_unlock();
> -			return -EAGAIN;
> +			return owner == current ? -EDEADLK : -EAGAIN;
>  		}
>  
>  		if (!p) {
> @@ -940,6 +954,18 @@ int tcf_idr_check_alloc(struct tc_action_net *tn, u32 *index,
>  	mutex_lock(&idrinfo->lock);
>  	ret = idr_alloc_u32(&idrinfo->action_idr, ERR_PTR(-EBUSY), index, max,
>  			    GFP_KERNEL);
> +	if (!ret) {
> +		get_task_struct(current);
> +		owner = xa_store(&idrinfo->pending_owners, *index, current,
> +				 GFP_KERNEL);
> +		if (xa_is_err(owner)) {
> +			idr_remove(&idrinfo->action_idr, *index);
> +			put_task_struct(current);
> +			ret = xa_err(owner);
> +		} else if (WARN_ON_ONCE(owner)) {
> +			put_task_struct(owner);
> +		}
> +	}
>  	mutex_unlock(&idrinfo->lock);
>  
>  	/* N binds raced for action allocation,
> @@ -958,6 +984,7 @@ void tcf_idrinfo_destroy(const struct tc_action_ops *ops,
>  	struct idr *idr = &idrinfo->action_idr;
>  	bool mutex_taken = false;
>  	struct tc_action *p;
> +	struct task_struct *owner;
>  	unsigned long id = 1;
>  	unsigned long tmp;
>  	int ret;
> @@ -978,6 +1005,10 @@ void tcf_idrinfo_destroy(const struct tc_action_ops *ops,
>  	if (mutex_taken)
>  		rtnl_unlock();
>  	idr_destroy(&idrinfo->action_idr);
> +	id = 0;
> +	xa_for_each(&idrinfo->pending_owners, id, owner)
> +		put_task_struct(owner);
> +	xa_destroy(&idrinfo->pending_owners);
>  }
>  EXPORT_SYMBOL(tcf_idrinfo_destroy);
>  
> @@ -1354,6 +1385,7 @@ void tcf_idr_insert_many(struct tc_action *actions[], int init_res[])
>  		mutex_lock(&idrinfo->lock);
>  		/* Replace ERR_PTR(-EBUSY) allocated by tcf_idr_check_alloc */
>  		idr_replace(&idrinfo->action_idr, a, a->tcfa_index);
> +		tcf_idr_release_owner(idrinfo, a->tcfa_index);
>  		mutex_unlock(&idrinfo->lock);
>  	}
>  }
> @@ -1463,6 +1495,11 @@ struct tc_action *tcf_action_init_1(struct net *net, struct tcf_proto *tp,
>  		err = a_o->init(net, nla, est, &a, tp, userflags.value | flags,
>  				extack);
>  	}
> +	if (err == -EDEADLK) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Action index already reserved by this request");
> +		err = -EEXIST;
> +	}
>  	if (err < 0)
>  		goto err_out;
>  	*init_res = err;
> -- 
> 2.43.0
> 
> 

This is all quite complex for a rare edge case. Can this be solved in a
simpler manner?

Especially with LLM generated code, whenever the solution seems out of
scale to the problem, please follow-up with a prompt to ask that question.

One LLM suggestion (unreviewed):

Right now net/sched/act_api.c:880-941 inserts the constant ERR_PTR(-EBUSY)
into idrinfo->action_idr as the reservation marker. v2 leaves
ERR_PTR(-EBUSY) untouched and adds a parallel pending_owners XArray just to
map that same *index to current. Instead, struct idr is already backed by
struct xarray (#define radix_tree_root xarray), which natively supports
value / tagged entries (bit 0 = 1, xa_is_value(p) == true, distinct from
aligned struct tc_action * pointers 00 and internal tree nodes 10). We can
store the reserving task directly in action_idr's placeholder slot using
xa_mk_value(task_pid_nr(current))

pw-bot: cr

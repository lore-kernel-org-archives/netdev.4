Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284788;
	b=1CRI4/OcYQHlwXLVUYI5bF92epXXdm5RRvaemVmlZM5dgPGOkZj/YL2DqG4GEHi93tzy
	 2A/5praW/EWEddyJLxlIhz5PQ7iUk2ZZ4maI7iDHsh/Pa25/w9xVKaLKOKz8zrd2cF63T
	 AZ9J1tA+tMpcyb88ERPeLk5zDdUHVaew/oKjDHMba4l5UqkrUZewtWq/4ah/7Xp42BCHj
	 CI3xjA12AuwuQHdQWJLCNRBs4pMygryDD7gzSONHyTjQNu+qdsKhP8vr3hzb+1z+qoOiq
	 MTFlJRtIusuyOI+BTHMVSoJ19pelkQ5B+MQwIEuPawToIh5yowFT83O/E86+RSlcMJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284788;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy;
	bh=aJr8PzF8nQ+GHKCHzEFarm+IPRhsXX98obS+Asyf52M=;
	b=rL+T4EBOQ6IMVgy+msS5axFzwLw6KceehwW6u48BZoe39i89edzuSC190B+4Be8Bjd53
	 uAKSYzEj+Op+xbZTosRWJfF/XTMCJyMSUK3D2Xz3RQ79Q1sz5BbSo5F/QwuWm9AB0V9Qh
	 TkpdohITJFcRFEif70obL+opJPKIWeA5iKvsfnvcmLZCOxXMOGkzADK9CLOCgj+Nvw6ck
	 EpSbD6NiTcQ6tHztqanLdPdJ9rk8nzl985njdDPdCFdFxeyt5i8qFgEHymulfct6AdqSF
	 FHwC6xjIc60xVDIL6B6rByTb8SSUhDTyxjLVYAkBT61EtJMGii0NbNyPNeI4oueHIWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=m7oz8m83;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46EB606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 07:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=m7oz8m83
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id CFE472074F;
	Thu,  3 Dec 2026 08:59:44 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id fAS22jMSoeeB; Thu,  3 Dec 2026 08:59:43 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id CC1942067F;
	Thu,  3 Dec 2026 08:59:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com CC1942067F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796284783;
	bh=aJr8PzF8nQ+GHKCHzEFarm+IPRhsXX98obS+Asyf52M=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=m7oz8m832rO/OC8jbLRLJNOkPD5XqdkUrqykY6aQZd5O+wvYZViTSE+wr+sdHbjDF
	 RGyQQjUi/WF4I2U0JfS+GwFIUL0FWP6P5Y6erH6ZdhP35y9AQTecO+d35/eXwnj8Qz
	 p8op4h0/6Res4wKdNTLASktFvBnEPAS5eLLUL3a7lGf3VcBHjLx6ElPE6HdweYptZw
	 CQ156KsOa91NPeX16q5ovnFVaPQ9+JM58hO2WeywTHqRkz7EhrxtlpTiNof/c4HVRD
	 aeEaQXpQVzYOJZf4jvca68QSXc2BDW3XBzXaOrr+ifGcwTkFXAGm5K8+ApKqb+/DqD
	 lRQeQGWwCtXKA==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Thu, 3 Dec
 2026 08:59:43 +0100
Received: (nullmailer pid 1116650 invoked by uid 1000);
	Thu, 03 Dec 2026 07:59:43 -0000
Date: Thu, 3 Dec 2026 08:59:43 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <davem@davemloft.net>, <kuba@kernel.org>, <herbert@gondor.apana.org.au>,
	<netdev@vger.kernel.org>, Jianbo Liu <jianbol@nvidia.com>
Subject: Re: [PATCH 21/22] Revert "xfrm: serialize state GC with device state
 flush"
Message-ID: <axEhb1YV8LkH8Znl@gauss4>
References: <20261201124252.1163254-22-steffen.klassert@secunet.com>
 <179621715417.3146.5170339497297011327@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179621715417.3146.5170339497297011327@kernel.org>
X-ClientProxiedBy: EXCH-02.secunet.de (10.32.0.172) To EXCH-01.secunet.de
 (10.32.0.171)

Ccing the author of the patch.

On Wed, Dec 02, 2026 at 01:12:34PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] xfrm_dev_state_flush() in net/xfrm/xfrm_state.c no longer
>   guarantees that all device offload state for `dev` has been freed when…
> 
> --
> 
> Revert "xfrm: serialize state GC with device state flush"
> 
> This reverts the xfrm_state_gc_mutex. That mutex serialized
> xfrm_state_gc_task() with the dev_gclist walk in xfrm_dev_state_flush().
> The flush now takes a reference on each state it frees, and it relies on
> "xfrm: Serialize device state teardown" so that only one caller frees the
> device state.
> 
> Link: https://lore.kernel.org/netdev/aqfZNeR58HLm2x1o@secunet.com/
> 
> > diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
> > index 92c3631a43bf7..d48c88f2df64f 100644
> > --- a/net/xfrm/xfrm_state.c
> > +++ b/net/xfrm/xfrm_state.c
> 
> [ ... ]
> 
> > @@ -1018,7 +1015,6 @@ int xfrm_dev_state_flush(struct net *net, struct net_device *dev, bool task_vali
> >  out:
> >  	spin_unlock_bh(&net->xfrm.xfrm_state_lock);
> >  
> > -	mutex_lock(&xfrm_state_gc_mutex);
> >  	spin_lock_bh(&xfrm_state_dev_gc_lock);
> >  	hlist_for_each_entry_safe(x, tmp, &xfrm_state_dev_gc_list, dev_gclist) {
> >  		xso = &x->xso;
> > @@ -1035,7 +1031,6 @@ int xfrm_dev_state_flush(struct net *net, struct net_device *dev, bool task_vali
> >  		}
> >  	}
> >  	spin_unlock_bh(&xfrm_state_dev_gc_lock);
> > -	mutex_unlock(&xfrm_state_gc_mutex);
> >  
> >  	if (!hlist_empty(&flush_list))
> >  		synchronize_rcu();
> 
> [Severity: Medium]
> 
> The commit message says "Nothing is left for the mutex to protect".
> With "xfrm: Serialize device state teardown" applied, can
> xfrm_dev_state_flush() still return before all of the device state for dev
> has been freed?
> 
> The dev_gclist walk in xfrm_dev_state_flush() skips any matching state
> whose refcount is already zero:
> 
> 	if (xso->dev == dev) {
> 		if (!refcount_inc_not_zero(&x->refcnt))
> 			continue;
> 
> This relies on the state GC freeing that state, and on the trailing
> xfrm_flush_gc() waiting for it. However, xfrm_state_put() drops the count
> to zero before the GC work is queued:
> 
> include/net/xfrm.h:xfrm_state_put() {
> 	if (refcount_dec_and_test(&x->refcnt))
> 		__xfrm_state_destroy(x);
> }
> 
> net/xfrm/xfrm_state.c:__xfrm_state_destroy() {
> 	...
> 	spin_lock_bh(&xfrm_state_gc_lock);
> 	hlist_add_head(&x->gclist, &xfrm_state_gc_list);
> 	spin_unlock_bh(&xfrm_state_gc_lock);
> 	schedule_work(&xfrm_state_gc_work);
> }
> 
> Consider this interleaving:
> 
> CPU B (e.g. netlink delete, process context)
> xfrm_state_put(x)
>     refcount_dec_and_test() -> refcnt == 0
>     <preempted before __xfrm_state_destroy()>
> 
> CPU A (NETDEV_DOWN or NETDEV_UNREGISTER for the same dev)
> xfrm_dev_state_flush()
>     refcount_inc_not_zero() fails, x is skipped
>     flush_list is empty, so synchronize_rcu() is skipped
>     xfrm_flush_gc()
>         flush_work() returns at once, nothing is queued yet
> 
> Even when synchronize_rcu() does run because other states were collected,
> it doesn't wait for a preemptible process-context putter.
> 
> In that case the flush returns while x->xso.dev, the netdev tracker
> reference and the driver offload context are all still live. The driver's
> xdo_dev_state_free() and netdev_put() then run later from
> xfrm_state_gc_task(). That is after xfrm_dev_down(), xfrm_dev_unregister()
> or bond_master_netdev_event() has already finished.
> 
> At the series base, the flush called xfrm_dev_state_free() on every
> matching dev_gclist entry whatever its refcount was, and the mutex kept
> the GC from destroying it at the same time.
> 
> The mutex didn't cover this gap either. The window comes from the
> skip-on-refcnt==0 logic added in "xfrm: Serialize device state teardown",
> which this revert depends on. The code is unchanged at the end of the
> series.

We had this race already before this series. Should be fixed, but also
with a followup.

> If a driver tears down its offload resources once the notifier returns,
> could xdo_dev_state_free() then run against that torn-down state? On
> unregister, would netdev_wait_allrefs() also be delayed until the GC work
> runs?
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201124252.1163254-2-steffen.klassert%40secunet.com

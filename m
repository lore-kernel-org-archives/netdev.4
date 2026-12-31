Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691705;
	b=gp9moVFW+D/cUztLViD6JdUGP+uyJssaEBP1Xjf9RSKVA1FVFrcWJDMONfzSzfyNtncG
	 TT4y5UkrrK8fjDKu8eSJyI/RyK/b7oxvDHet0AFP8DWdtGXvsLfP/KzQCae9B3sPp+XVf
	 HK+HMudcwq2iD1R+hUMo3LaSyIWjtg8d4STF0QNJbY6+NYrPrVIoxLJFf2vXGFTE5UnNs
	 ShnSopWJjHnPgsgcKLxwS5zZ4xr6t+KT+67KKG8g4f5gIdUehdqAHkEYh4fAXQ38oLjat
	 1EVBA6Wzk+MRnSxniT9ITZ6dD3PDeH6Uaof8nMXKxFKLjjjiW5JojDT9JQCUv7XLBLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1sFZLB4kqx3owpMm5QtmR3Er2uVt0acsfavdvH5Jj6s=;
	b=n7ea2SMnAQhYBfrz/mJ6LrW22Op/9hr4/q/p15hT5W27wzrivETu78KEoiwdvZjWsJHV
	 90tZPlPcyS5NsdJMoBGdrF1KbFHJ6q4aDiXqG5wmO9uKwvzZBj2xbnEgWOKViqowZCtZt
	 tdp3qWseta7fxuaGpXEkb9gKP9ncp11ciabZwSZf1zhNfQ4K026HjeMywEIb4rPdtwVUo
	 JOCpSWagtGeiBD0GrEQCzDNjenoTPxJh0DhUXMdatR8uI1UoXXDrKVI9uB1APA0wUOXRW
	 duUtp5e6cP1zH3LqfHCiD8YevzK1pRBxYRBDY8eybIs6h3IlZnB/jzbwRd8/v8JsC+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEV+pW+j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F5B606A690
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 04:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F5B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEV+pW+j
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c5a63083acso5826938e87.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:35:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798691703; cv=none;
        d=google.com; s=arc-20260327;
        b=oh+pCeWcdcr6tnapl2B/HKcW5OrYtHNpYIouRfr4MbXrfL7Q1DBAvbNgeZTXsYc7W3
         F6cI5Utza7eGpkMusKhybIcmSwbc/mesOA1rSksb443W/aGtjbmyh1U6euCkhdA7TpWm
         cQ8HOc9l4fgxpB1N7wZIqBaD/+t6ChEUFrlKHL/gFdbYr7riGfcrHghYvz3s2/lRrbvo
         qW1GuFyTSC6hYTPoJuPzK1+wxpsBePbdARD57TvJ5N+8eMnWRSlBSnTInFvuisyydV8b
         2CCRWTywaI+rZlhaEinhLI7SoOzAPTxHSWZovVjOZLKKp3WqjtY1EMh03kVNAVXMa476
         /hFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=1sFZLB4kqx3owpMm5QtmR3Er2uVt0acsfavdvH5Jj6s=;
        fh=fv1hGEZTRJPH/zRBWcGbZ2v3KLLe8KCv8Di1dOd/fTo=;
        b=kZhVUuXAMvYkXxZzWzZAaeB3gvKFmLkX1wxtTQ1puAhlhbz9dd63KPNs1GrpSGoDs2
         FfDvpZm003Rb9H14FCNIXWTSU1RPAMEeGsQkL53thkZgocG+UqWsBiZCElmlHQUOt5sE
         bgVp22GS/Rv5TAGf1FFwO9e/OHn7Jh9h74/PhYf1Ydbm5u3qPpjXMhidNnedkbEdFTMb
         Y5JRg2IlnZJApniPYXXi5w5n7D7EerSqDPt4DitV7uQLA7F2m/vj6iTmMm7VG2t9nXFq
         MIURTolk2S+hRqINiWibZMgo5A3MOyp+vPHF/o9AcIZmrkMHXeBlIx3I3EhWXm8cP3FY
         covA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798691703; x=1799296503; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sFZLB4kqx3owpMm5QtmR3Er2uVt0acsfavdvH5Jj6s=;
        b=OEV+pW+jSzP7JhQVLUerHAXYg4TuHc4OQSWg2NobeRKRtYQrPeWJFIrIbN4pWVw5Gu
         1JiwKFSpkSjdEbJcXxSTD6U/9RE2cJEdHNG5Jfg2app83wiJOs0aZDzLGdrB/BALAjtL
         r6qXKQpuJSlWVT2lWhkB0LuwCkF0M5OKZK69GMMBN0z8YqTmBqB0XGUH0H4245Jree3i
         0Pc7Sl/QDjROqpYjbdusnlV/hB0y5aEujsPsPmxCG2pI+0Mo4Qc/4QwR8ia/M9GwuvIY
         nzIUNa6rwCkw02rvW5DvMa9AGXvtV09GdecUJnlv3rO20HwZkhT/UAFrtFea7PkpU698
         vFqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691703; x=1799296503;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sFZLB4kqx3owpMm5QtmR3Er2uVt0acsfavdvH5Jj6s=;
        b=Uo+BW+T8mkF6cyAxghK7zdzI8F47E99zdIQjKOkwVrz7XOl4OAHfUcuOtLf/NxmZEH
         Xyad5/CprRqaMWZP9gyMt1GJEi4xnz4W99fz0yg5JnAJ4k/OYhK/ZePJTs9RudCbFLZo
         eAOQ2kCeaNWq3gaZ0Z0zue4SgcUlb3kaHvDavnLtdsjX8sDcIA0WAjOstEyCWetvNEOT
         9aeijIXuJgyPenppD6qL9N6rHVAAln0wzSxLmGKfZXgMmEa4+6e/LIWhdCP6sAwwxqDO
         CgzlQohKXBgfek/4cpkiaCzT9jp6VhDO8szL/WTcuWxS1dKD89yCBXQ1Z/FzTXdp0dee
         aCjA==
X-Forwarded-Encrypted: i=1; AL+hErG787bovitX4wyY66SU77dwsT9ikFJJgcZfWWa45uJXdlJpXBsS3S2PlU90OmsiGLpxCCkWaO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBh2Mj002VZG+zhPwtNQOBUo638NpyyXAwH49fvf3vI8XjAfZU
	9XzvKaMxs8zzNBDwPTFobj54mz2lONr7GOvFw21dutpUBlnQz8sCJmb1Ic08kiEugUCz2rEC2Sk
	oKvqjLf5nN/lWEB6fiv1hOresFfZW9rI=
X-Gm-Gg: AZFdTZcwOUfd7Qg+n+yuarxpdT9fA+FOuun9qGACaNMXHha3LcWYHy/S4i4lsFzmLnE
	UQVNzwiwa2F+n8NLWsKAj6tuwAFvOmLi8bkanzwJ4O3qq2ybf6vfNW2w7T66lIqTaxZW7SaT+5D
	MUJM2XC+YqGw3kV+Mc8V4FrSsSgmhTaB+pw8CVu9TrCC8XEGprqgifc0hTFd25EQrQAitIZIUdQ
	wTuUrxMHbny/Wqd6TPa55LcxuFzo+M70qgy5kDz7Hq8uqCNNohidZ6Jy25WqkvZeWQLhG5FUR3o
	BJ8WQnGOil3VMKVldlLZ+3fTH0X5Vb5KF7UMK0UgBiowJo0ZhsmJU5kJJ8XFVcptxlPGNPgPsbp
	bsLto3UCVjPyb/r2M0BAh7XybOvc8/USaejk1x23fQCAEKCkm6LxJdgDLsiGAP1p4V8c2IY0MkS
	SsCedwvmuh5zTCZ449eX9BseuKux9xNMgPOlArrsLkW5gGsvP/v+2x6BISeOVkkPVHODVnbyk=
X-Received: by 2002:a05:6512:3d8c:b0:5c5:cee8:4825 with SMTP id
 2adb3069b0e04-5c5cee84983mr5158625e87.34.1798691702680; Wed, 30 Dec 2026
 20:35:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 23:35:01 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 20:33:28 -0800
From: Yaohan Li <shunsheng1218@gmail.com>
In-Reply-To: <179818867332.179043.5602596081771950133@kernel.org>
References: <20261222084816.1993819-3-shunsheng1218@gmail.com> <179818867332.179043.5602596081771950133@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 23:35:01 -0500
X-Gm-Features: Aa3M54o8IB1vV_8am7_nCGsji9BS2O89aM2FDR6THS0-Ikiuki0UlAS8M2kz2xI
Message-ID: <CAGTEBTZF3ETgenYJ1Pu67EEq6GdesUTi4EUSs+=UZLp==vgVLg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/3] net: usb: usbnet: preserve EVENT_UNPLUG across usbnet_stop()
To: netdev-bot+sashiko@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Thanks for the review on patch 2/3.  Inline responses below for the
planned v4 respin.

On Fri, Dec 25, 2026 at 08:51:13AM +0000, netdev-bot+sashiko@kernel.org wrote:
> > Note that defer_bh() still queues dev->bh_work for completing URBs and
> > other paths such as usbnet_resume_rx()/usbnet_tx_timeout() can queue
> > bh_work; full teardown synchronization relies on terminating URBs and the
> > work/timer cancellation order in usbnet_stop() and usbnet_disconnect().
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but is
> the usbnet_disconnect() part of this paragraph accurate at this commit?
>
> usbnet_disconnect() only cancels kevent before freeing the netdev:
>
>     unregister_netdev(net);
>
>     cancel_work_sync(&dev->kevent);
>     ...
>     free_netdev(net);
>
> It has no cancel_work_sync(&dev->bh_work) and no
> timer_delete_sync(&dev->delay). Those calls only happen in usbnet_stop(),
> and unregister_netdev() only calls usbnet_stop() if the interface is up.
>
> defer_bh() still queues bh_work unconditionally:
>
>     if (dev->done.qlen == 1)
>         queue_work(system_bh_wq, &dev->bh_work);
>
> Take a FLAG_AVOID_UNLINK_URBS driver such as aqc111 that was brought down
> with a normal ifdown. Its RX/TX URBs stay in flight after usbnet_stop().
> On a later unplug, could a late completion queue bh_work that runs after
> free_netdev()?
>
> The later patch in this series, "net: usb: usbnet: terminate URBs and
> drain work before unbind on disconnect", seems to close this gap. It
> terminates URBs in the down case and adds timer_delete_sync(&dev->delay)
> and cancel_work_sync(&dev->bh_work) before free_netdev().
>
> Could this commit message leave out the usbnet_disconnect() claim, or
> could the two patches be reordered?

Agreed.  At this commit usbnet_disconnect() does not yet shut down
dev->delay or dev->bh_work; v4 will drop that forward claim from this
commit message.

> > @@ -193,6 +194,9 @@ static void intr_complete(struct urb *urb)
> >  	struct usbnet	*dev = urb->context;
> >  	int		status = urb->status;
> >
> > +	if (usbnet_going_away(dev))
> > +		return;
> > +
>
> [Severity: Low]
> This isn't a bug, but this patch carries Cc: stable and a Fixes: tag for
> 04e906839a05. It also bundles several changes beyond keeping EVENT_UNPLUG
> in usbnet_stop():
>
>   - the -ENODEV return in usbnet_open()
>   - the TX drop under txq.lock in usbnet_start_xmit()
>   - the early returns in intr_complete()
>   - the EVENT_DEV_OPEN gating of the throttle timer
>   - the rx_submit() re-check
>
> The commit message describes each of these. The intr_complete() change
> only applies once usbnet_mark_going_away() has run, either in
> usbnet_disconnect() or in the usbnet_probe() error path.
>
> Would the backport be easier to review if the extra hardening went into
> a separate patch from the EVENT_UNPLUG fix?

Agreed.  As Oliver also noted on this thread regarding the netdev
unregister_netdev()/open assumption, bundling these extra checks into
the EVENT_UNPLUG patch broadened its scope unnecessarily.  In v4, I
plan to remove all five extra hunks from this patch so it only
preserves EVENT_UNPLUG across usbnet_stop() via
set_mask_bits(&dev->flags, ~BIT(EVENT_UNPLUG), 0).

> > @@ -553,7 +560,9 @@ static int rx_submit(struct usbnet *dev, struct urb *urb, gfp_t flags)
> >  		default:
> >  			netif_dbg(dev, rx_err, dev->net,
> >  				  "rx submit, %d\n", retval);
> > -			queue_work(system_bh_wq, &dev->bh_work);
> > +			if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
> > +			    !usbnet_going_away(dev))
> > +				queue_work(system_bh_wq, &dev->bh_work);
>
> [Severity: Low]
> Is this second test of the same bits needed? The enclosing condition in
> rx_submit() already checks them, under rxq.lock, just before
> usb_submit_urb():
>
>     if (netif_running(dev->net) &&
>         netif_device_present(dev->net) &&
>         test_bit(EVENT_DEV_OPEN, &dev->flags) &&
>         ...
>         !usbnet_going_away(dev)) {
>
> rxq.lock does not serialize dev->flags, though. usbnet_stop() calls
> clear_bit(EVENT_DEV_OPEN, ...) without it, and usbnet_mark_going_away()
> sets EVENT_UNPLUG without it. That means the re-read after
> usb_submit_urb() narrows a race window but does not close it.
>
> Would a short comment help explain why the bits are tested twice here?

Because rxq.lock does not serialize dev->flags, this re-check does not
close the race.  I will drop this hunk in v4 (which also avoids
touching dev->bh_work in a patch targeting Fixes: 04e906839a05).

> > @@ -643,7 +652,9 @@ static void rx_complete(struct urb *urb)
> >  	case -ETIME:
> >  	case -EILSEQ:
> >  		dev->net->stats.rx_errors++;
> > -		if (!timer_pending(&dev->delay)) {
> > +		if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
> > +		    !usbnet_going_away(dev) &&
> > +		    !timer_pending(&dev->delay)) {
> >  			mod_timer(&dev->delay, jiffies + THROTTLE_JIFFIES);
>
> [Severity: Medium]
> These checks are lockless, here and in the matching tx_complete() hunk.
> Can a completion pass them just before usbnet_stop() clears
> EVENT_DEV_OPEN, and then arm dev->delay after the final
> timer_delete_sync() in usbnet_stop()?
>
> For drivers without FLAG_AVOID_UNLINK_URBS this looks ordered:
>
>     rx_complete()/tx_complete()
>         mod_timer(&dev->delay, ...)
>         defer_bh()                 /* unlinks skb from rxq/txq */
>
>     usbnet_stop()
>         usbnet_terminate_urbs()    /* waits for rxq/txq to empty */
>         timer_delete_sync(&dev->delay)
>
> FLAG_AVOID_UNLINK_URBS drivers are different. After a normal ifdown
> their URBs stay in flight, so a racing completion can still arm the
> timer. At this commit usbnet_disconnect() never calls
> timer_delete_sync(&dev->delay). Could that timer fire after
> free_netdev()?
>
> The later patch "net: usb: usbnet: terminate URBs and drain work before
> unbind on disconnect" adds timer_delete_sync(&dev->delay) and
> cancel_work_sync(&dev->bh_work) to usbnet_disconnect(). With that patch
> applied, the remaining effect would be a usbnet_bh() run on a closed but
> still allocated device.

Agreed: these lockless bit tests in rx_complete() and tx_complete() do
not provide a synchronization guarantee against usbnet_stop() or
usbnet_disconnect().  I will drop both hunks in v4 and rely on explicit
teardown synchronization in usbnet_disconnect() (evaluating one-way
shutdown APIs such as timer_shutdown_sync() and disable_work_sync() for
final disconnect teardown, while keeping timer_delete_sync() and
cancel_work_sync() for reopenable stop paths).

> > @@ -874,7 +885,7 @@ int usbnet_stop(struct net_device *net)
> >  	mpn = !test_and_clear_bit(EVENT_NO_RUNTIME_PM, &dev->flags);
> >
> >  	/* deferred work (timer, softirq, task) must also stop */
> > -	dev->flags = 0;
> > +	set_mask_bits(&dev->flags, ~BIT(EVENT_UNPLUG), 0);
>
> [Severity: Medium]
> This isn't a bug introduced by this patch, since the old dev->flags = 0
> behaved the same way. However, set_mask_bits() still clears
> EVENT_NO_IP_ALIGN here.
>
> smsc95xx sets that bit only once, in smsc95xx_bind():
>
>     set_bit(EVENT_NO_IP_ALIGN, &dev->flags);
>
> smsc95xx_reset() runs on every open and programs the hardware RX data
> offset:
>
>     read_buf |= NET_IP_ALIGN << 9;
>
> After the first ifdown/ifup, rx_submit() would take the aligned
> allocation:
>
>     if (test_bit(EVENT_NO_IP_ALIGN, &dev->flags))
>         skb = __netdev_alloc_skb(dev->net, size, flags);
>     else
>         skb = __netdev_alloc_skb_ip_align(dev->net, size, flags);
>
> Does that leave received IP headers misaligned by 2 bytes on
> architectures where NET_IP_ALIGN is 2? qmi_wwan_netdev_setup() sets the
> same bit for raw-IP mode, and it looks like it loses the bit the same way.
>
> Since this line is changing anyway, could EVENT_NO_IP_ALIGN be kept in
> the mask too?

Source inspection of smsc95xx.c and qmi_wwan.c matches this finding.
Because losing EVENT_NO_IP_ALIGN across usbnet_stop() is an independent
pre-existing bug with its own origin and Fixes: target, I will keep it
out of this BQL/disconnect series and handle it as a separate patch.

Best regards,
Yaohan Li

pw-bot: cr

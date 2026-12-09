Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839649;
	b=4ZHp/rWAxUI7SByeeRGxMlaFJs2lfajUMGBNNa7ghHPjyMXjv+FI/dy/d97OwJskiY9m
	 0UyVyQ7gfj7xnFXPJgc8n6kEVrGKD9MWI02tsPtbT38+cIP+UScN5F+o4C4J74DAMDDPc
	 cMjmJKtOPhm1tJ3ZmPJn6SGi2CBvpRSg0yEOeqYmamwcH1jOkszb05sfAkh+SCd5K+9Ag
	 4NUCqwvHB8acJDjjHtqDGbPerrWs8ak596QcNySQB9EWdoeaKW1W4EfGS26vxpt/ogXsN
	 mAYbNrX3nUyQd4xm38H+feaWBYMByR3Zex+fRhviHMKmSKbES57Dj/moV2rQ4MseraA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=hqQeKnaMP9y1SaCiJaZUQ4ha/skelueVcv5hp9EvVVQ=;
	b=Vy2VAjtJQRU+ddOtnKGsw9iQI8H6IYoX/uMvMiz+7tFgYCseXsrk0BP2HZKvHwnzB7pW
	 AMUE5w/czgV2C6o0Bal0oVUffr1YrCKm7hE+7XOXewfFMLH+4YqCTrBOx57fvKlPA7ilO
	 UqVoV2/a03hP5+UcQM3obibUf4kZMUaYd/s+FsYRlNMC3Jh5/avlQ511M8TsGz3kX46kF
	 gncm/2ELOjzpzrnATYG9gGyko6Q/+u6oZhpLWq1aJq6qRkzboFVBgcL7lpBr9jidDBnG/
	 zZa2nHqtHQhHA/K8FKw5HT/KyillruC4Tv2PBDCdBwp2IFYDtWLJA9417dq3JHK6TOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g0ybRX9E;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C013606A325
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C013606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g0ybRX9E
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so590287b3a.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796839648; x=1797444448; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hqQeKnaMP9y1SaCiJaZUQ4ha/skelueVcv5hp9EvVVQ=;
        b=g0ybRX9E9wCjoBiZtWo4oWSRwb6E2GjDEZb71kkXDQEex+mUJa7+qM+JLsEiUgqtil
         Vn6vBKCaHviBbv3ctTpBrj6A3CltdV20xmzx8JkhXQNqmPRSb6lCyljiAAUU6jyKIdm8
         JpptqhU5RMEfREdXedsbCJRnnvuJ3MwjofbXRNQJGNQLtYetJR3xqYM944LDoAsZW22r
         2lRqB/L+28qgbRKdTNHy2SjxI/+IxGVrf/jDbPtny6QNcB4GqiZszx+Asx+J3Th1G37q
         wqVbQ/TFOlrK/gHT1ezeq9knKzQEpFCIny6hlkVh+36mzffuB/QYPPDY6TaSyOuaEheI
         bU8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839648; x=1797444448;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hqQeKnaMP9y1SaCiJaZUQ4ha/skelueVcv5hp9EvVVQ=;
        b=S4wl8ptNlgLigqbmolap6/rugd9D3h7xQntn/HCEnL3PPUx0ly6TSMpj6yd7uarwdC
         39a8Rfc3tzVUZhGpZPlyTUQxdLlLKNIE32u8qVcNs5z/9hYqVeOYmsu05VZ6F+rfCvT9
         KYL2eUG9xkz75FBtduvcKuK6O+bofO1TlLzqTbqFd7B8cBmSmNKTTXCQ9kVMe738dmPh
         rZNCitrkdkma/+YQirAJeP/jDXIPIDVw3/Gll7wI8aFF8mEuus1JGxKmvMZTf/589RBz
         +lDxOAYkb5gfKZvC7AWIPfUiPtQYrSiK5yXWE4hLlZpKr818nSLDO3Qc35hWPZxIVxg8
         2vhQ==
X-Gm-Message-State: AB4q+uEQsQDpPJoTUQiweVeV1BPvJkKdriMbDGl+osl1v8Tztl02IZ38
	xmb5qqmfTdGnErV9Tc8Cr5K9EOW3vGOE/LIF5/iCJOAO+TxUiWRMFqmSaKYjr7rMTPg=
X-Gm-Gg: AZFdTZcuyFvaZYOo+JqdMv/PTH+jEOLBQpwIUU6mWvgaKA9BVXxdwYqqkwmzfOAB+YI
	fYmwdelX9uyCzz95Z9DKShz9vUtP3UIvgg5BvzodjFX+v1D3UbfeykEn3WpGoQr/gYKaOTbB8oi
	2MBea70EZS8y3yJ4IhIc64hjm2oqsaX6Q3S1ROk0LcUqqVkzGtERzI4G3LUcAMMSJ1sRvDAvsNi
	+DyFdJtPyhbrT+nuoSJkHV/4HkOEBGYHv42CNLo8aVEXU9KwJ0UWcIk/tUH7GE2iYRUJvpBEiRC
	6TPsxxLEv8fMx5KUWL+Dr4Tqjxu0DfDSzaGg7HGFYy3SPcrCiUlyxn7XO1+stveEklidvXVAxVa
	88uRr+yuw8NUrceJH4JHjP9V+DO2TlD30/evH26d2sp+VtoLYAgsCyZGPk3iWxdoPWMfuuqfGxp
	veE7jx3ehLEYZXAfMSWpvDemvqSKG4BDGLcs5EOWV+4DQtnAdUdo2L4yiCG7WChVRD9sJapztE0
	zJ1RDl0NjpWvrw897KFncLS9mhtvDuoKjqGUwHMC25PKtEFGksyuH/o2K3KIBVeZ3kNR4zcT3Hg
	1HIYOvJcgWxffoNwLbPCfLB08BoyOjNwJ3ihnDOb7XCd/89xftmKhlhaWPbLWg==
X-Received: by 2002:a05:6a00:8c01:b0:8b6:54c2:a752 with SMTP id d2e1a72fcca58-8e4fb2ce2fdmr4070545b3a.12.1796839648413;
        Wed, 09 Dec 2026 10:07:28 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:1::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d26a8sm2187330b3a.16.2026.12.09.10.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:27 -0800 (PST)
Date: Wed, 9 Dec 2026 10:07:27 -0800
From: Joe Damato <joe@dama.to>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, michael.chan@broadcom.com,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, bjorn@kernel.org
Subject: Re: [PATCH net] bnxt_en: Re-arm the NQ after a netpoll poll
Message-ID: <axmY34PbZOk3zLq2@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org, michael.chan@broadcom.com,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, bjorn@kernel.org
References: <20261207223627.1713589-1-joe@dama.to>
 <179677014147.3148.6877685575941883901@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179677014147.3148.6877685575941883901@kernel.org>

On Tue, Dec 08, 2026 at 10:49:01PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In bnxt_poll_p5()
>   (drivers/net/ethernet/broadcom/bnxt/bnxt.c:3430), the new condition…
> - [Medium] bnxt_en: unconditional NQ arm on budget 0 in bnxt_poll_p5()
> 
> --
> 
> bnxt_en: Re-arm the NQ after a netpoll poll
> 
> This patch makes bnxt_poll_p5() write the NQ arm doorbell whenever the
> poll budget is 0. Under netpoll, napi_complete_done() returns false. A
> poll that consumed NQ entries could therefore leave the NQ interrupt
> disabled.
> 
> Link: https://lore.kernel.org/netdev/CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com/
> 
> > diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > index 9f8ceca047f7b..246beb0bae1cb 100644
> > --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > @@ -3427,7 +3427,7 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
> >  				cpr->cp_raw_cons = raw_cons;
> >  				BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
> >  			}
> > -			if (napi_complete_done(napi, work_done))
> > +			if (!budget || napi_complete_done(napi, work_done))
> >  				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
> >  						  cpr->cp_raw_cons);
> >  			goto poll_done;
> 
> [Severity: Medium]
> When budget is 0, this writes BNXT_DB_NQ_ARM_P5() on every netpoll
> poll, even when raw_cons == cpr->cp_raw_cons and this poll never wrote
> the NQ doorbell at all. Is that intended?

[...]

This seems like a performance issue and isn't worse than what existed before.

> [Severity: Medium]
> Does this arm the NQ on every netpoll poll, including idle polls where
> raw_cons == cpr->cp_raw_cons? Before this patch, an idle budget 0 poll
> wrote no NQ doorbell at all.
> 
> This could matter in the driver-internal close path. __bnxt_close_nic()
> stops TX first, then tears down the rings, and only disables NAPI after
> that:
> 
> __bnxt_close_nic()
>     bnxt_tx_disable(bp);
>     ...
>     bnxt_shutdown_nic(bp, irq_re_init);
>         bnxt_hwrm_ring_free()
>             bnxt_disable_int_sync(bp);
>             /* NQs are then freed in firmware */
>     ...
>     bnxt_disable_napi(bp);
> 
> This close path runs from the reset task, from ethtool ring and channel
> changes, and from the FW reset close. None of these take
> npinfo->dev_lock, and netif_running() stays true throughout.
> 
> With a netconsole bound to a P5+ device, the TX queues are stopped at
> this point. __netpoll_send_skb() then calls netpoll_poll_dev() over and
> over, which reaches bnxt_poll_p5(napi, 0) while NAPI is still enabled.
> 
> Could a netpoll poll in that window re-arm an NQ that
> bnxt_disable_int_sync() has just disarmed? The comment in
> bnxt_hwrm_ring_free() says:
> 
> 	/* The completion rings are about to be freed.  After that the
> 	 * IRQ doorbell will not work anymore.  So we need to disable
> 	 * IRQ here.
> 	 */
> 
> Could it also write an ARM doorbell for an NQ that firmware has already
> freed? bnxt_disable_int() guards against that case:
> 
> 		if (ring->fw_ring_id != INVALID_HW_RING_ID)
> 			bnxt_db_nq(bp, &cpr->cp_db, cpr->cp_raw_cons);
> 
> The new path in bnxt_poll_p5() has no equivalent check.
> 
> Some context: a NAPI already running from the IRQ could re-arm in the
> same window before this patch. The legacy bnxt_poll() has also armed on
> budget 0 without conditions for a long time. With this patch, P5 does
> the same, and the arm now happens on every idle netpoll poll.
> 
> The commit message describes the bug as "a poll that consumes NQ entries
> writes the NQ doorbell without the arm bit". Would it be enough to arm
> in the budget 0 case only when this poll actually advanced the NQ
> consumer?

I think this is real. I dunno. Maybe a v2 would look like:

  if (raw_cons != cpr->cp_raw_cons) {
          cpr->cp_raw_cons = raw_cons;
-         BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
+         if (budget)
+                 BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
+         else
+                 BNXT_DB_NQ_ARM_P5(&cpr->cp_db, raw_cons);
  }
  if (napi_complete_done(napi, work_done))


I think that might be right? I'm gonna mark this as cr and drop Michael's and
Bjorn's tags because the above is a big change.

I'll hold off on sending a v2 for a bit so Michael can weigh in on Sashiko's
report and my proposed v2 above.

---
pw-bot: cr

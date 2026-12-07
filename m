Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667796;
	b=08a+HlS8p3dFZ20HPUv0TVntSjhCdrOMGCD3GjxdGSiDWBL9sAGT7pn1Rl2U4vgPUzD8
	 MlMniVre8fockdPmS1WApOhCoJy7olqo6CMF3rWkWwC8t3+CYFKBIiMmqErqcaJZj8WYp
	 /LuY91FWKx1Xquztaem3F2D4X2InC/FADDIm6GLeoS88sDwW1a3C0Cjj7qORYknrGDoub
	 z5HJVpxsHng4EmTcetiKNGcZiI3zgeRbL1MykfzFU7X/qHdK/V2Ok5UhsMeFmA92CJnmM
	 EK4GGVqKWisd0ro+OU5C2YJYTNDFKV76/ilkMvDz1s7u2c1BrB3iA8Xn7Dzl7u3/9vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Pw+UAP+UVpiHbBIPD7/VxIELg2jK1degheuLeANm/Ss=;
	b=Oz01QyFfFoCR8TsP4p8VGU/BjcMvPWdpvsfXKOetjYDPc1blXN/VWp+RCwYChrIAOmTX
	 Lpod4kkvObB+BNl6RP+pjXRh92lXfoxb9hVKeQDdOI3BZLgO966YZNE+vUHF4jN0nIh2o
	 DGeJkMb86gYazH6cB6FhX1HMPuU+OUHj0zf4PVFfLCwxT85SzMoqt+ZnPp+Grbd2f2lfJ
	 ZH6G2kEZH07gJoVOtmjijw7dkAX4jF7bNXbtVWZA0EmZbn2h9GHmBbdTKFzQsLA6sjV1v
	 cnWggYEVqdVIDR560SNh4KpIPH5ByZqa5IIB37HEPsRaDp4pNacMHW4tS7gQgF6g0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dWZg5vMV;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEE4606A687
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEE4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dWZg5vMV
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1660035a91.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796667795; x=1797272595; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pw+UAP+UVpiHbBIPD7/VxIELg2jK1degheuLeANm/Ss=;
        b=dWZg5vMVu8w2ryAPn/4HjL4ZUhW0Api63ZYBhWtDntMuwJAFkIgHA3wI/RKyla/N4L
         v5ss4nEq9THAvvWGPTSqLLY3Sr4cdqqmi0P6Xg++c0b08+9anc7kKakQIoH9wNqKPZQM
         xXxBlhLL3fyMc5c6gRcqH8C4eBWOSUhJGuDc5JYmN8moZfYA/yyrvVqrjwm0HiDebjH0
         Io6EfF492eIS8jkkLIO0X3XNEKhhDrGVmlsEdmu2Mfk/t6TCD+WJd0fuzN6URLp4Kzg8
         Pn+uTjSGsC0RfHyAErcqqKEdC3tAcqmAkyV38JY85yWpgQDoW2YUJ7YgUDt2bSAodPIq
         HShQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667795; x=1797272595;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Pw+UAP+UVpiHbBIPD7/VxIELg2jK1degheuLeANm/Ss=;
        b=IiSkKDktOIzNUNsfbG56cJGEOsLexNbataoxaCc5wetN81afD2CzIpIK0/nqnjQD7W
         QCxP2G+lkqsr0CSPGyUXNPPxbM3zk6OerYvsnBLuHTec7pnZEA6hBOOqZ1kVMkJrgRCl
         BBCVUzA9QO46j4t4szDf1XcVCXe88skPwjHdyNwhQiCOlf4ykXcx9bBydvbN9ynIPeCk
         puaiugioOnhGhXub5VORstjxeQtNTOdMBG/8Za/DulnjiDP8rpWBzs3uN5lnhnqwsLqu
         mkdGTwEWhCOEOzNXIZUWqYXb3ZvMOcU74B4N7NcFdpS3Um1Nm2LNE5Y4a4Ij7Bo1l26F
         jRfw==
X-Forwarded-Encrypted: i=1; AL+hErGiA3r17LQS6w2VoluMHWNr1eO09zCQ6DBrDtFaJfmfdMfWO1xA9GvEVofoWkTNFNUt79IImMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHScQj95zwn0snNZeQUXCuNCwA5dCa1jagzBCTnJlHs5exKGXha
	g7UJUcbwiZrBhSS30SeMmZZM8lAgwajt6ijjff+dygQ3M+NWXIWubryQJmWh9jf+18w=
X-Gm-Gg: AZFdTZdvfq/N8/oDOEGX6naAew2ATNziA4iA2+ObtphGYCnF/GHr3+xTGH5yt3dDdq+
	HPWWCsY+3PKGR89IxgxVkBKlxSQ0/w/BxNX3w9/dZXLoZc7fc7YqKVqyTSyUpA4RP39mpfsgmyy
	KKTQX3WMSecl+pVRjPbortCGBDm6+3Q9HoOxJUzpqo4QC31DD4suV7B72rNICbe9lSuwjDZPeF3
	phtOxw1Ha3GwqASeodlRyjbblmpDOaPW7lZU680bvER5dyKViIFAOQkHBaDLhjZYq2bbWyyO0wB
	oTt9KCdkl8E/eP4z9xJPEcxkw1vo93pwWjgH+UGneEpaTP1g/U3EW00Q9t/kNfyNAq7NKcziyDq
	eyE1WTVZ+PaL5AuVZ4UWSX/+5Sm5HE8/hwZUQmKY9q6iOQ3z4qeO0EIv9BFquC6je/GnPA1Kt02
	ZurClj9CHBow2Hsu4DapZ5EEbH0FmfYVyGf3Ll2scqbZ5aRqwduJfFh3TV6EqN1KIbs6t7DD6t9
	zJffB7rNgaAikyUWinsAH/HE0Ki77aK30SM89l+S2aXcpBSV08Bz4bBobQa/6Np+o4m7v70jMj/
	00IOHON8GC6Rv2YggKuQwEg6CvUOOSwNSZPxOJfFjg==
X-Received: by 2002:a17:90b:280a:b0:3ab:e588:c295 with SMTP id 98e67ed59e1d1-3b5e069840amr9786157a91.42.1796667794647;
        Mon, 07 Dec 2026 10:23:14 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:51::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd1d254sm384719a91.5.2026.12.07.10.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:23:14 -0800 (PST)
Date: Mon, 7 Dec 2026 10:23:13 -0800
From: Joe Damato <joe@dama.to>
To: Pavan Chebbi <pavan.chebbi@broadcom.com>
Cc: Michael Chan <michael.chan@broadcom.com>, netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] bnxt_en: Fix NIC lockup caused by stale NQ consumer
 index
Message-ID: <axb5kcQ+CmZrr3EP@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Michael Chan <michael.chan@broadcom.com>, netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261204200334.2294555-1-joe@dama.to>
 <CACKFLikOPYrjKj1dBo=3MD0oeQcqCBu02n6=JvZ8uK4FeNfdkw@mail.gmail.com>
 <axNFstlJtPCuGzI/@devvm20253.cco0.facebook.com>
 <CALs4sv3ncRw0jWDe99stU_9qMMyb8Ju1cfH9YXWkpciQGoqy=g@mail.gmail.com>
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
In-Reply-To: <CALs4sv3ncRw0jWDe99stU_9qMMyb8Ju1cfH9YXWkpciQGoqy=g@mail.gmail.com>

On Sat, Dec 05, 2026 at 08:49:42PM +0530, Pavan Chebbi wrote:
> On Sat, Dec 5, 2026 at 4:29 AM Joe Damato <joe@dama.to> wrote:
> >
> > On Fri, Dec 04, 2026 at 02:22:49PM -0800, Michael Chan wrote:
> > > On Fri, Dec 4, 2026 at 12:03 PM Joe Damato <joe@dama.to> wrote:
> > >
> > > > @@ -3419,10 +3420,18 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
> > > >
> > > >                         __bnxt_poll_cqs_done(bp, bnapi, DBR_TYPE_CQ_ARMALL,
> > > >                                              budget);
> > > > +                       nq_moved = raw_cons != cpr->cp_raw_cons;
> > > >                         cpr->cp_raw_cons = raw_cons;
> > > > -                       if (napi_complete_done(napi, work_done))
> > > > +                       if (napi_complete_done(napi, work_done)) {
> > > >                                 BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
> > > >                                                   cpr->cp_raw_cons);
> > > > +                       } else if (nq_moved) {
> > > > +                               /* NAPI stays scheduled (IRQ deferral or busy
> > > > +                                * poll) and the NQ is not re-armed, but the
> > > > +                                * HW must still learn how far it was consumed.
> > > > +                                */
> > > > +                               BNXT_DB_NQ_P5(&cpr->cp_db, cpr->cp_raw_cons);
> > >
> > > I will check with the HW/FW teams to understand why this is needed.
> > > If we finish polling within budget, the completion rings should be
> > > armed and our NQ should be big enough for any new entries without
> > > updating the NQ doorbell.  I'll get back to you in a few days.
> > > Thanks.
> >
> > Thanks for taking a look and following up internally.
> >
> > I agree that a single poll can't overflow the NQ. The problem is that many
> > polls in a row can skip the NQ doorbell write.
> >
> > With defer_hard_irqs, any poll with work_done > 0 resets the defer
> > count, so napi_complete_done() keeps returning false under steady
> > traffic. Busy poll always returns false. Each of those polls re-arms
> > the CQs and consumes the new NQEs, but the consumer index the HW sees
> > never moves.
> >
> 
> I see Björn is trying to solve the same problem here:
> https://patchwork.kernel.org/project/netdevbpf/patch/20261203112343.3524699-1-bjorn@kernel.org/
> Michael, should that patch also wait? We should let Björn know if so..

Ah, I missed that one.

Looks like it was applied earlier today and solves the same problem I am
trying to solve. Had no idea both Björn and I hit the same issue :P

In that case, my patch can be disregarded; I hadn't realized Björn hit the
same issue. Happy to continue the discussion in this thread (or in Björn's).

Not sure what the correct pw-bot is for this: superseded or rejected? Let's
try superseded and see if that cleans up patchwork for the maintainers.

---
pw-bot: superseded

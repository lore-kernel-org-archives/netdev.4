Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574249;
	b=RGSNXUGz5E7bXxnsqe3Sxcnb8kt/FGSi48CC0G16y7433XBrVfpZPXLYbFg5Sd95Z/I+
	 6xvqwl0EZEq0z7j5OSNAfa59Q1UkGi3mjmfyvSFDXTo44xxSyglFmeVsg8JVDVbkYMIL/
	 oEZltdWH5BACEkBbx1H4Jxcq2DOIcGc1bZRMtQGNgwm1ECNpKgDueKl3kYFi2KNxl+eeT
	 l2qkHkT2csKRDaZBtubx+0niVxI8ohGtMdCTnAEvtNfGnd14Fvmd4zLr7euWlSaPf3Zwp
	 GIv70ghDLMgMs3eOpXUtcGB9nVd4w/JmBhiC8R2mp+acHcYyHiVf+nnm/WWUfXAh9Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qcVnsDKD3KMPEfbVgqq1Wn2gx3ozpdKYWbUf7SckZLo=;
	b=w2MeTZ/e3hK6Woz2tXGLX2l/0Xh5E/qTUhvfH6uAf0PAR3MRK9etNW+Bo8myTyg4VDdE
	 6kONSvNgdbywrDaS0Pz3t/v7G99r8ajPEAxi/XM8mJqfdjUPi6ZUTo1S4nP4hss3q1/iX
	 txybGQr8B0jFGJN0yMYxQrqTCHIzgc+jkALZQWFPRVTzNlAmyooIY+zzstIlDz2Zq9Tj3
	 a5o8PNAFrborYbHhN1AhAdIey95lvxSDUDd1IcY194eJjgJ1rBqEhY6sjcyRFjQPlnSD2
	 Q8P0EbsX8opBYNHg8B+wqBzE74xuKyLfDlmDnYKA54dDC5s4YHJCR+nnv9xQhyrtcng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWTdzbCK;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BA0606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BA0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWTdzbCK
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1b5ed0cb6c7so3957775c88.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798574248; x=1799179048; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qcVnsDKD3KMPEfbVgqq1Wn2gx3ozpdKYWbUf7SckZLo=;
        b=eWTdzbCKv9Wdx0j8MVG8VWeZJovjNYaLcgEt/DryZJaLFCa36hgUAE6OaJ/hyqp93L
         dz6zI6jrciBtPG8So8h/YWKN8eoS9J10BlDDoEtlB+uWvpNgRzO6m+nU72JIjknipeFl
         n3FLMdIxvyH07n6fe1v7Ufk3clBW0ZIOsJM/AeXE9d8mPp+QGNjzo6oTAMNqhh52LJxY
         Ddzd1/cLi/b6E3JufDkrW0fsfU30/ADNuYzJhP8g+JyVK3lPi+v5CzHuY0KSgQo5kGSq
         GBvdTI8yL+n8UA+QSyHjRJiZNVoSC/WVLrhmbQEqlX+6r8fsjoR0lGxMXMKIvaeIO8Nl
         jyHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574248; x=1799179048;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcVnsDKD3KMPEfbVgqq1Wn2gx3ozpdKYWbUf7SckZLo=;
        b=gnFuNT4UFvmsQ1Qf+k2umQD743oFWszx3doKqMOjngaFSpGyheILaOIE6NPzCELKyu
         04eq2S6hcMbqDqdLIMFW9Ji0Eorqzcw7vATmRcxHmPYomO44xnJHRsbRTAMpywtAEaHQ
         k6h9r8psP+sP0TzW4a9vCMC2piSsasvv38eWCUlivse2BwmEpqzxnx6BVreYsrYZGBQ6
         FJ0DMpvgkSMNGGH5L2HljGr1rZcJBtBkzO+13qG6/y9LooUBApxPKdE/IJUgdd2zdSTy
         cDrf2GwcPryu/zYZqETQVAuc+x1MafLYw6RZE3geNOAHBPrelbXLKVFrxxYqzVcqQkgU
         K+ew==
X-Forwarded-Encrypted: i=1; AL+hErEYPSe23qXXJTtejp43Kdn31SYWp+Z6YvGE/oeOlUhQUnNIuXRJxaySGCglFt0JxrX/jOEigBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfORAD4dFtvhFkGBJAjUOHRJXOoT/KPBY0Y2Ux3RgZZvS934w+
	t0yM8/ROQknPuxgi5QM5c/AgYmsjiURtcJ14dCnRfzxYTQxoYmeiP7rp
X-Gm-Gg: AZFdTZfMt6BZ5TG87g/Xy3hQFv9j0KYouEWkaw81uV4w2aVbz4xY/h5/05Y7MS4Ianv
	i5iw03HFvaPcAfHwaPzXEqaful/Oslgt7X6wt8b6LMoKUVt0At+AP5Mrmn031YR3RCIP1d4ssaa
	XQrmQNAD1RFA/NLsZ4haH1nn2+aydWeMrRiDoZEpWVCD4S2Bnzo+4tJDrG3MoMF2uVxVL7C8U3U
	E6+zbKSKkclbU5JNvsALRmSBPDzGd13vPktXi6Xqeehd8gmIEzySUABttYcRwGAMbjD6jHyAlXq
	iro4bR5JVMY554MwNCET4r0Huscbcju2BQ97djx5BkaJY542+LATvXFFfQe6Z0GxxJw6pXNl3jV
	cXN5le0C36DaX6UKIdVI+d3On2bzEl7Wxe0P2nEwyB4BgmQSN7IQ3YuZgHX8zvY2egEqmrD59I7
	61p9/MxuwGstVkVoB70F//cepxgkNJVu3EpLew8XPM4JA2B8Pi/PYXyu9pYLvuakTvF8NGqmvZJ
	JE02RGrMdEFu6BS9U+wZvNsqnNrkUSGFsAggmiO26ETRMy3h+7ct5preEpK5vnYxuYMB3HfSiTE
	8i7/C8YVNrPxFfG6LMFYqTQ/kD3RpIrCw8EA743KXRyt
X-Received: by 2002:a05:701b:4583:20b0:1b6:15cc:b7ef with SMTP id a92af1059eb24-1c9b8c2a1d4mr22703909c88.25.1798574247408;
        Tue, 29 Dec 2026 11:57:27 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:45::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm106470458c88.11.2026.12.29.11.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:57:27 -0800 (PST)
Date: Tue, 29 Dec 2026 11:57:21 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Sabrina Dubroca <sd@queasysnail.net>, Cosmin Ratiu <cratiu@nvidia.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Faicker Mo <faicker.mo@gmail.com>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org
Subject: Re: [PATCH net v3 0/2] net: fix self-deadlocks syncing features to a
 locked lower device
Message-ID: <azQPhj54yxrCfHyJ@devvm16445.scu0.facebook.com>
References: <20261229011252.4163902-1-eva.kurchatova@virtuozzo.com>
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
In-Reply-To: <20261229011252.4163902-1-eva.kurchatova@virtuozzo.com>

On 12/29, Eva Kurchatova wrote:
> An upper device that lacks LRO disables it on its lower device under
> the lower's instance lock. Two notifications can get there from a task
> that holds that lock already: NETDEV_FEAT_CHANGE of the lower, and then
> NETDEV_REGISTER of a net_failover primary. Originally triggered by
> enabling mlx5 LRO on a host with VM macvtaps on top of it, an identical
> syzbot report was found. Does not reproduce with the series applied.
> 
> Tested in QEMU with lockdep and KASAN, netdevsim as the lower device.
> The net_failover runs had Runyu Xiao's net_failover fixes applied [1],
> without which lockdep turns itself off as the failover device registers.
> 
> [1] https://lore.kernel.org/netdev/20261220102809.4083760-1-runyu.xiao@seu.edu.cn/
> 
> Changes in v3:
> - Skip the lower's lock when the notifying context holds it, instead of
>   a trylock with the job deferred to netdev_work, which runs without
>   RTNL since commit 5a81c72ef9ad ("net: run netdev work under the
>   ops-compat lock"). The feature is disabled synchronously again.
> - New patch 2: the same deadlock from NETDEV_REGISTER of a net_failover
>   primary, which v2's trylock also covered.
> - Rebased on net.
> 
> Link to v2: https://lore.kernel.org/netdev/20261027140121.1192299-1-eva.kurchatova@virtuozzo.com/
> 
> Changes in v2:
> - Send no NETDEV_FEAT_CHANGE when disabling the feature fails, the upper
>   deferred the job again and the recursion overflowed the stack.
> - Run the deferred job on a detached device too, instead of dropping it:
>   before the patch the caller waited for the lock and then disabled the
>   feature regardless of the presence.
> - Correct the kernel-doc of netdev_features_change() that it may disable
>   features, and explain its locking.
> 
> Link to v1: https://lore.kernel.org/netdev/20261023000951.237641-1-eva.kurchatova@virtuozzo.com/

Sorry for coming late to the party, but have you considered a direction
similar to commit cd1c188db109 ("vlan: defer real device state propagation
to netdev_work"): make the upper's FEAT_CHANGE async.
We'll have to fix each particular upper (including your example with
macvlan), but at least it is gonna be consistent with the direction
in cd1c188db109?

Also, you mention the reproducer, would be nice to have it in the
selftests tree.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281795;
	b=FCGaUvh7BkjXaESUti9xgBdLcKZEkIKP76jWdvMWWRjQFmEIavFnaH3Bv6pWxJJmbXo1
	 yFSm5OWODEZRCnhqGg+CGPtHzxjZsyQGaiK9ki1QQ5x5GpJvfcSUOoWwv+BKhc9rg42IB
	 5xXR5ihq5dC2TdzNHxIiF3XmWlxmuS/ymIsVwsVvsc14HoTAwJ/WLskZNausyo7aXte8A
	 uBj7JYdB3t77Xxe3OSkfHbXcD052MkDBkk12lvQcFYGD/36GLseLcqWQkAv7oxieVM5zt
	 /VTxAzNYXB7ZtYvnwgZCPxk2aiEuRPc4lbSqirBCF6/cAzeO67aMIm4uyxglxtP7VkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
	b=s7IcdGW0olUFYq+s9tj6oYSaOZgQ+zbb2sFCF6mg5MCPbcnKXYqIpE+IzkC9ByTqe1o9
	 1VpMp90iUixva8ehx2XH6wWZnCysyBvXp+MkOvxqmAL5v83WB6zpxLXZk744Xu+2V3rYJ
	 20yOcdToj+yp8jzyzO7Ihb30hv/RB7TTEm5MYy2wYe4QxPpbJi2TpSmOYhW1Dlq2C2n5C
	 g//aF6ra07FJ1IRp7eMg7ckQ0MfcdH15/cGqQxFBxg/GcSUS0CdmjMb2nKEfJ4p7zsPUT
	 rnQIwujTfjRCFCKvkMQFIBJt0BECa1WmSd+bMQjY9GOd0CmDK6LEKN9m3zq1gsCIFtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3EAuxBj;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124D8606A324
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124D8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3EAuxBj
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so421885e9.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 12:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281793; x=1797886593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
        b=X3EAuxBjDuTCMUF1UmsYQx6zBGBoBrVPX7OZ0mi7hCIZo6TruI0Qo4SIMKz2Rsq72j
         gsOIUQWa8vZbz+mNaQ9UlxNGOmZN2ZQiR4NvJBSUioKjNb+oejroUT/mOIM7PKswm7F6
         Kywv30R86JaBQjnZLE8PKtjrFo00PHpSg/ETdAkjUlyE8PWtLbGIY/z2Ue4JpW4YxZH5
         iO5bO5+yRuEDwf873yN6L2ud1V3lAOB6rsFVz2bCWgvVTUegyTes/2r8Rtf0l0xT2RbA
         ssjGkon3ot3yB94cHFrDtmvwIOsvc7l3MrvxbTN80N5BkciYQ/pa1iUN9m5Go71HX7s/
         EYIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281793; x=1797886593;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
        b=pkyoed6SIyHkr5wz28wD7noo2AZ+e+DazhzOKhWoI12KeIpSz7B72vYTadN7b43T+j
         7wfJys7tQyso0IG4+G4ZAhkh/dRsj9Oxi7vXGUpmImzTGA9jJ5xbqIMaqIgwlLQ55cXe
         7nkGibVEXk3P0lTcqRMSe5ZFlKeOYS5hjuywkO44K19IstfW3kGt5aMhB83dow4JRS8s
         0VNi4pJeYWg+ULY9mLlmT6t3B8O8SzjiMAjdCd0U2RAK4F750SAsLgyeMeLdmZTkWR/e
         0Oh6BP7BWwQaoceKnrkQgNX1mbega+ntqZQbuTveW8gzOHb6x9BpXkhtSQ70wqH9Kd2Y
         7rJw==
X-Gm-Message-State: APuU4Z+z94Yp/2/XLtNfLeg8m2T3N+k2FxZJVlvFG3a3hmBzlUmhcJfq
	J0zsrPASNaLJGytG1Zxdv6w/E8ejhHr0FVtcBIuXeCDiDL2hDO58M7Mo
X-Gm-Gg: AZFdTZcTfsiR5OwFR1HJVv01wezQRiDKZ4OKwv/CNQtJiis/eNlxGlt/spCOrmQHsLO
	nfD95eHVSHh+Nn6hoLnFw51xmlL0exUCPAzacIFEo6yvd2tIFEjF3buZNyl/KX3/1kC0YsFG5lD
	W2raHZ8zFBuk0X/pAW/4cWzxr2zlBWhV/D6UuWYouMwZFbJplIkYbnoq/gPrE+7rEsEAd9VEUSm
	jfqjXVrTgNkIypvXr2Gkt9pFL5yoTKiRp4CCz8KWalZFFKhP+2bzr5M6oyojOyeBT82TWhcxjT8
	MQWmRZgwBzeVZ0FosEIfhgjQQ60YIG91G98/uT70IemY2id0Q3Lg/l13RVszbN/h9tFWcl8yGK0
	pxZvcYKFAdGdDlQ+9JWcY9J5cjlykMLgTyigt9G1U5mHAygqcKiP2cGbXVQ6VDOUbliVvi8MIin
	nmon2tmzBuNMoHUrBRYupnBZ5TCXpBC3dwF+2Knt2YaOtgDpgTMr/8G7rVLJL6FJzzEeklOPsl1
	7jMCGQLJOE9a3UMOviX0s5z/IMI5YfSsEd2S8nwY81hi21fDB9K/zALX0dPOoKxg18XN39Tc/J0
	N499pjyPsbuXpwuKxg1Um/USDO2wu/bdGqmpkDaRESkYSqSF9k6BLVZZf0FkilCU+sE7Iu1YUFf
	TLyiO+Mew7p4=
X-Received: by 2002:a05:600c:354b:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bc34d3bd78mr166173725e9.15.1797281793445;
        Mon, 14 Dec 2026 12:56:33 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903826760sm388634f8f.19.2026.12.14.12.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:56:33 -0800 (PST)
Date: Mon, 14 Dec 2026 20:56:32 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261214205632.2b2cb6d3@pumpkin>
In-Reply-To: <c4e8900e-0555-4d9b-a6e6-22bfe0574de3@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
	<20261213103051.48342-5-simon.schippers@tu-dortmund.de>
	<20261213113716.51f50737@pumpkin>
	<c4e8900e-0555-4d9b-a6e6-22bfe0574de3@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 06:56:46 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> On 12/13/26 12:37, David Laight wrote:
> > On Sun, 13 Dec 2026 11:30:51 +0100
> > Simon Schippers <simon.schippers@tu-dortmund.de> wrote:
> >   
> >> +				netdev_tx_completed_queue_batched(peer_txq,
> >> +								  1, 1);  
> > 
> > With the current rules there is no need for that line break.
> > 
> > David  
> 
> Hi,
> I agree, it is a bit ugly, but the patchwork checkpatch run on v8
> warned about it:

I thought the rules had been softened a little, allowing 100 columns.
And that is exactly the sort of line where exceeding 80 makes sense.

The other option is to shorten the function name :-)

David

> 
> WARNING: line length of 82 exceeds 80 columns
> #251: FILE: drivers/net/veth.c:1024:
> +				netdev_tx_completed_queue_batched(peer_txq, 1, 1);
> 
> total: 0 errors, 1 warnings, 0 checks, 211 lines checked
> 
> https://netdev-ctrl.bots.linux.dev/logview.html?f=/logs/build/1236171/15068454/checkpatch/stdout


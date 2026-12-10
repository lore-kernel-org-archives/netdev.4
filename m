Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891785;
	b=j88w12J0/g00sscv7VKdOurmjn3Q7RdFRGvBQSm34L7uYiosvPQV9YmVK/e7Rv64v+PY
	 ATr/fIBulFVasVDJXWjvfXDXyODAm/hHg5Zry3e1roayv/cKP5niIk37Sn70DBzSLJknU
	 DW+8BpFGrcMUxbz0/dnScfcopXD5kouQnapg3jYurC7Mi20THUKKN3AFvD8w5aXFrX3fy
	 4H7MHTPkuTmImRJoFVe5CooGFYVjChg+QfWYx18YeiDyx2FQ3ghPL7NmFgflwIk/PkMSO
	 vlRLCUnKv6iYh6b+zCCHo0MsiaNAc0ZikGGQXQKpQiywln0yk7ETAi1pFm4yYUQkaDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891785;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
	b=R+LK1awb/YFgCSYm7HYX76Ya2MxAOEHTHOKgN5sYqzPykp7AAgLX+aevKMD0xPEQC/YM
	 A7oV5/pgXWYtyHRxrDl982ruQ4O3EZxkNmP8CykT57XVRsc+q4TkdMYndkUxRfQfZoW4k
	 VjT9a1TNdrw9TOi1JChSWWDv38+DUnrksiVdx2uX6yh2OUxJ+kuhyu6dbou0yTHBq6mg2
	 AteyJzowZlTYbw4/fj1CV/RfM3fOny24Ly2q8hx+3vs3QSHx34VfLhrOlpNOAwHyozxFe
	 LkRjdvVU3gMoTB6Z087TbB6K4sth1sxi/rL2YvOKyvMGrDEsMccXjR93W5Q7Hdhg7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="hty4qz/p";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IAyA6UNw;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734F3606A32F
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hty4qz/p;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IAyA6UNw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796891783;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
	b=hty4qz/peaM4sdpgzZc1M8FGw/ifI3YdmYv+GVSLYnqpz1LkevMSpx6rJIN1bmcR7BEqwL
	PvCZ3/R+g+GyB1GVi6aF5wYnoNHM9RcN4ZnBlLWZ30QHvnFwNNdrS19HwtAzkRO0HFDPSk
	DY+EBUso9SM53sl88qLDgRyHlkkhEtk=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-437-kFz1LWhMM7iFMxtDr_6MfQ-1; Thu, 10 Dec 2026 08:36:18 +0000
X-MC-Unique: kFz1LWhMM7iFMxtDr_6MfQ-1
X-Mimecast-MFC-AGG-ID: kFz1LWhMM7iFMxtDr_6MfQ_1796891777
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a82fb7e71eso1156031f8f.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796891777; x=1797496577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
        b=IAyA6UNw/ZAKxcOsfWBMlHCbSas862jSBg8F4NzJexkGrRDqnn15BksuyUAhMii81B
         rLeQdVhL5pvbbtPvQAEguEnwrgXzn2EqYzwBTyDCmSBdr4fcYRPEz1Zwcccx+TWlnuXH
         s1tMoQEiFzoKStOGiaRc8CzlxyHw/CiIxvaEW5ZD1CgpAZnxuQTNYBsqSpCLwh5puqL1
         3ym89Mkbm02IDvF1WZtET6jVK5jYvig9zGI+FiCrI8qfX4y5y4NbUQiXIZ2ny5mFCQ4o
         J5XtlFZA0358QkW9FlQQsEo/dgTPPtn9NtelgPxBKWOF4QRObvUW5U20dkDKSIQRwK8H
         na3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891777; x=1797496577;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
        b=aQUM+0n7AaMFw9RQFqNqLXgWxix+SUobwGTanZdmyTzhtV8peLAVrPu/cLxQAlU/tx
         +XsfQj1cg4uuywJCLBOeskKQYAYYzAEvi1aiDUu3Uyg6ozcFgHl40cxAq92yl0ghmhoo
         S706WixSMkDim4UV7yVhSPGoc71dVqwaex+2odn3v1LfSJ+d43qH3jvXgH8jAPDg8pE4
         jpgMSuceB9mFqqUj0xHCiYxchxbz3FTnAfY+smarfcCfkv/JyGN/WrU3dafqAdU7pG4L
         6yiMs5qb+Bbkpzko0jNMDoGsrs38gdVBRTC+3SlIvwQrIHhp/CjLVqJn+YtKAeLFBLsv
         Uo0A==
X-Forwarded-Encrypted: i=1; AL+hErG9R3ftzVkcoJipp4eP/5FU/FMLvuYLjjey6lBlB4hZgpFhiZWFE0GmOHC/vkrTrT7k0dlkzXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiJ7PzdTcf7H5HRi51OHxTWHtuT6etwYLwrZXKzi8+wm+oJ8br
	Oo4MSFD7l+jfJe/ln6FjrV9b2iytrSoWy8PAbnSgUHRQ1QeHlUDZkLb8Ggthxb3vG2YZsKhrGhb
	q0yTKcnYewlBSJVKJTvuCG0SNmvmmD5qSV1wmyQQ1DqLrDwd6TFRAfhKtYMF3hpTn/A==
X-Gm-Gg: AZFdTZdkEeSKOWZ06pR4XihWACcRwqTZ2TFQl/Qy43GxRRFgs5alaMuonCoh+wM6vB0
	ovow7pllx/9GReCvyXNC7iJ7GcLuwSeC4fEF9/9NWUgOskO0XLKxfU/mqSwlhwm1M+717iqD/dB
	zb1WvF6t1sC5TETHYddWU1hjd4gcAoWsQ9IveYWYdCKlqkvrQ9FJzABWgb5tqytE8QFQtb40Vy4
	ck4lBdU1pkF5BZK7CyVFVE8ZuVggbi7rNXG5pmQMXzt1uQVhOYvHv9dbA3sSlmKzP8GFkSgheP5
	kedlF02rVVgFGIAssykMrn1DutYZxZFXsUsR8sN1coUZQ7nhtqX/np63bpyHLUaXjVJAN7Wk/kp
	e5qldRtG5H1dyod+O1b1vRnlKJhPmB5ew6bfZlyGmmSYpQiVDNuclPUickLe2AWw/REb4wSYylk
	+sP5LzBxTk0ImcXtNl459PAmQMHX1/vbl+EwDt87oLBsiK
X-Received: by 2002:a05:6000:420c:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4e04c0205c6mr8715972f8f.24.1796891777154;
        Thu, 10 Dec 2026 00:36:17 -0800 (PST)
X-Received: by 2002:a05:6000:420c:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4e04c0205c6mr8715915f8f.24.1796891776594;
        Thu, 10 Dec 2026 00:36:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm11661766f8f.44.2026.12.10.00.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:36:15 -0800 (PST)
Message-ID: <147621eb-ac7b-4e70-9063-5858b6df3516@redhat.com>
Date: Thu, 10 Dec 2026 09:36:14 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v5] ice: fix Tx hang dump using stale tx_buf[0].skb
To: Vincent Choiniere <choiniere.vincent@hydroquebec.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Simon Horman <horms@kernel.org>, Matt Fleming <mfleming@cloudflare.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, stable@vger.kernel.org
References: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 22:54, Vincent Choiniere wrote:
> ice_tx_hang_reporter_dump() always reads tx_ring->tx_buf[0].skb,
> regardless of next_to_clean. The Tx cleanup path frees the skb and
> marks the buffer empty without clearing the skb pointer, so slot 0 can
> hold a stale pointer. A NULL check alone does not cover this, and
> devlink_fmsg_dump_skb() can fault on the freed skb.
> 
> Using tx_buf[next_to_clean] alone does not fix the lifetime issues.
> The dump runs from the service task without synchronization with Tx
> cleanup or ring replacement:
> 
> - ice_clean_tx_irq() can free the skb at next_to_clean while the
>    report is being prepared. It calls napi_consume_skb() before
>    marking the buffer empty.
> - The ring saved by ice_tx_timeout() can be replaced or freed before
>    the service task runs. ethtool -G replaces the ring contents and
>    frees tx_buf and desc, while ethtool -L can free whole rings.
> 
> Record the queue index, next_to_clean and next_to_use at timeout time.
> Before reporting, take RTNL and check that the timeout was on the PF
> VSI, that the VSI is up and that the timed-out queue still maps to the
> saved ring. A freed ring can be reused for another queue, so a pointer
> match alone is not enough. Copy the descriptors and IRQ name while the
> ring storage is protected against replacement. If the check fails or
> the copy cannot be made, report only the values recorded at timeout
> time.
> 
> As before this patch, a successful snapshot shows the ring when the
> report is generated. A reset of the same queue after the timeout, for
> example by ethtool -G or an MTU change, is not detected.
> 
> Tx cleanup can still run while the ring state is copied, so do not
> dereference the skb. Retain only its pointer value in the dump and
> remove the skb contents.
> 
> Release RTNL before calling devlink_health_report(), which takes the
> devlink instance lock. Build the dump from the copied data and free
> the descriptor copy after reporting.
> 
> This leaves devlink_fmsg_dump_skb() without users; its removal is left
> to a net-next follow-up.
> 
> Observed on an E810 PF passed through to a KVM guest with Ubuntu
> kernel 7.0.0-14 (PREEMPT_RT and a local scheduler patch): a delayed
> queue IRQ led to a Tx timeout and a page fault in
> devlink_fmsg_dump_skb():

Do I read correctly that you need OoT kernel changes to actually
trigger the bug? If so this is net-next material without the stable
tag.

/P

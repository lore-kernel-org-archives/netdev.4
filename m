Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102155;
	b=479YrL+RZYVsIlgfPRbIctqgZuIPYmY55S1GALEKDLl4kpJuva1D9Z9QlmJhKdc5c/vO
	 VSIHJEu3TtoHZii4I+92DUJF6KWQ/qPZH/HENE/8jOnxMIWuXWhfj7nCJnpVq0AMCO0B2
	 r9MXdpEC6ha9yiOp170aeLvWaYH1+84Q8q2StiBfQD5/2C9L63XG/bA7o2WD5Ejd6ZomJ
	 XMnpM15i/olV9qES8p9sQaGpIbxrf8yvqq3XOXgNtTJ4OI/xegCzEEKDmb1Cpxh3ugl8c
	 xjv4q1nr61UJ/RmP88g4pU5WxcGmTUl/W+xF0Ru+1uAFGk9sGyqX63UPhcZhGZSyMbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102155;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
	b=rs4Zxx6HDOGXQGJp0FHRLA5HwMVlcKFV0DmSz+wo2nhgNQPa0BS35FG2Hh/rU0FAL3MT
	 TNlXmVWMO+WI/Kz4hgYD3sz1SIRIIX+JAY2OEAf3VrkED3WQBQ5Z4D30x7JxNhJq/VDXx
	 pReCubdd0YboRXGXV8fSyNT0ggKvne1j0NVUnQQAP1WPO28Yh2FHHCtxIs8MCWoitFItK
	 gdD1LWsfn44tCLiJQtl8wBnC1b9NTYqtEQooHHZD71zg5vrpGqfDV5fb4y7J3DHC58yaF
	 AoIylbKlOZjRaFom9aPJw7x6AgF6EQloOXiCF3TABCgATzWGRyCwy9TerBpCtZ5omLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ezzUkkWa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XkNJoGvF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB79606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB79606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ezzUkkWa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XkNJoGvF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798102153;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
	b=ezzUkkWajwOwcV8cLsJZxL3SISuyVpJQ5VS0GhziQaZNO6BYgK+1eMYC09iD6pZOATQKd3
	ybCu7t895yLPj1FqidyZNe5ix5IHf8PV24xWQkJyW376qNPWUwH7wtMp+VDwV8TfPmmELM
	6A9OX87WbmD1uOCRz6wegD/PcahUm6Y=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-382-9xvwog30MMydxKwPZuxb1Q-1; Thu, 24 Dec 2026 08:49:11 +0000
X-MC-Unique: 9xvwog30MMydxKwPZuxb1Q-1
X-Mimecast-MFC-AGG-ID: 9xvwog30MMydxKwPZuxb1Q_1798102150
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f13c7a5a3bso1404681f8f.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798102150; x=1798706950; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
        b=XkNJoGvFjeh5o/2PbiGKFPy/GQ2kz+QLX8tDAwtcU6KkkTvGsdgbF3tkILJ+UK3Hpg
         q6G8/9U9G1UPSlyUpKNHEBzwdvd1miqwC7WTmQppxe+YjSo4dP1ahTNuHXXVVQBrUDUc
         19O2n6k0BCoX+/w24SGSHUZCTqr2SmnUVPjJKQQSMf7TET2TKXnB9BeHRSG01CXYd8C8
         AgAiV9LpD8woZYe5y+6eixGiAjl4gbkrkVlGq7er32medDM7MKPGrE86ftfOkmDENinV
         kyd6um6aIYAAq/F5NhpUEov+Z2gNZyGS0uevTdyW//Yio3BawDp4wQnbIz15z4LqCGXu
         Jz4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102150; x=1798706950;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
        b=ZwijZYcK8Ia6OlQ06lH3Qm82h8wXk1fOGtZcqk/X+8K0BoI/sSHk3SV4gK8PjVeHbL
         sA4+1RB1mTIBMFmyQhD7etGIUMf9aG6EhKgcUGqUalQn9NP9wIKS8vmAMmnpTImVINLI
         ZbROKRTkB1gu4rqNMphDo7+fCbyPG3a/Ea8M9+hvVhPOt6KnDrIz/tKByAD7u12jXOqJ
         37PbAr2RpdAzdTVTxjL11XiGlN/1ErfBFIBxwKW+N7AJdjSdNhsB8lw1ywZLDVZICAC2
         dJ5vZOfTO+kHJCp/YlcEqMLc2U5haw6T1D51fxCbzRs8RDHugxU0u6kvcBFbw0qQbKhY
         I/3w==
X-Forwarded-Encrypted: i=1; AL+hErHqn17JX51R8fH0f6IV8NlJm5lv3yjlqYdXprUv5ZNeMV4zL36KkgW6RAuNv22uhJb2P8LFvVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLUlJn+9lbHXZZx2gnamdBLvb1vudNYFvADlp76fzvDhyGD8Rg
	XU/eBhMcdMwg7YFg55zAR+sgOH8Sx2OPtl51HNuY64vSfVCCCbxxVf4lSRu8fSmSjVJHEB1fLw4
	q4NZ9knTAS7LDIZsOqkQBChAY/ryVrz+hP1RR+0X1Y2CwPA1yLJcZLmkcFA==
X-Gm-Gg: AZFdTZfftdKqr+N2eexjUJ3bnwD4EUf8MCaOp5vf4qiHfOL3GTOOnZ+vMxBzWCEW7A5
	nxzgklMcuqN1rnwxsfoy8pekiZ6nj4S/FtN1n5bXX21xN9H0r1F9yJAB+FjCpmn+7cc7OtGUIfb
	y5XbxlTbVkWTIO8CoszNnnPQIfaxyQ+yEzzWxO9BTzzOzOmtsXiX/7+rMO6CweukbnqgDv2uFQM
	fW8BE43z6707ZvgIw7ff6kj0UkSxXSAMUaUGCxSRt5ZUrH+H6ZKebUOsU/90BgGWZr9Lo1kHuxn
	rtQpB7CDoT/tviIDCSGUXuDdVJL+a+UNff7jErvjL3fVTsWUsSyZPebOC8uhwwzU8xBmjSgt6cT
	UkR4ou8d/mjXp2l3i6mXI5Xgw61w+m5dMteDbjq/kWUV/JUpKNByo2Q==
X-Received: by 2002:adf:e012:0:10b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4effb7a703emr10152794f8f.2.1798102150180;
        Thu, 24 Dec 2026 00:49:10 -0800 (PST)
X-Received: by 2002:adf:e012:0:10b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4effb7a703emr10152760f8f.2.1798102149623;
        Thu, 24 Dec 2026 00:49:09 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm9937266f8f.35.2026.12.24.00.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:49:09 -0800 (PST)
Date: Thu, 24 Dec 2026 03:49:06 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: xmei5@asu.edu, jasowangio@gmail.com, eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	co%2Bf9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in
 virtio_net_hdr_tnl_to_skb()
Message-ID: <20261224034811-mutt-send-email-mst@kernel.org>
References: <20261223190548.3010183-1-xmei5@asu.edu>
 <OS3PR01MB1025154CE6F384FC861BF6C30E726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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
In-Reply-To: <OS3PR01MB1025154CE6F384FC861BF6C30E726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>

On Thu, Dec 24, 2026 at 07:05:49AM +0000, Jiaming Fan wrote:
> dup MST's patch:
> 
> https://lore.kernel.org/all/dfcede18b8d54519bf586b8e5099e89ec63bf014%2E1792668082%2Egit%2Emst%40redhat%2Ecom/


Hmm good point. Patches 4 / 5 in that series got stuck but I think I should
just repost this one separately.



> > inner_nh is never bounded against the frame directly.  It is bounded
> > through inner_th, which it must not exceed, and inner_th is csum_start,
> > which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
> > skb_headlen().
> >
> > That chain breaks because the two ends read csum_start in different byte
> > orders: here with the caller's @little_endian, but the parsing below is
> > called with a hard-coded little_endian = true.  On a big-endian tun
> > device the two differ, nothing constrains inner_nh, and
> >
> > 	iphdr = (struct iphdr *)(skb->data + inner_nh);
> >
> > reads up to ~64K past skb->data.
> >
> > The tunnel offsets beside csum_start in the same header are __le16, and
> > the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> > virtio device cannot negotiate them in the first place.  Little endian is
> > the only consistent reading here.
> >
> >   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
> >   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
> >   Call Trace:
> >    dump_stack_lvl (lib/dump_stack.c:94)
> >    print_report (mm/kasan/report.c:378)
> >    kasan_report (mm/kasan/report.c:595)
> >    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
> >    tun_chr_write_iter (drivers/net/tun.c:2143)
> >    vfs_write (fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   The buggy address is located 7872 bytes to the right of
> >    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> >
> > Cc: stable@vger.kernel.org
> > Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
> > Reported-by: co+f9eeccae9ffdde11@bugs.sh
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
> > ---
> >  include/linux/virtio_net.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> > index fc9667176f23..3135dae031a4 100644
> > --- a/include/linux/virtio_net.h
> > +++ b/include/linux/virtio_net.h
> > @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
> >  	inner_l3min = virtio_l3min(inner_isv6);
> >  	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
> > 
> > -	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
> > +	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
> >  	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
> >  	outer_th = le16_to_cpu(vhdr->outer_th_offset);
> >  	if (outer_th < outer_l3min ||
> > --
> > 2.43.0
> >
> >

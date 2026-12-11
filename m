Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985927;
	b=E1x54Wea7bmPbbicS+QEHLepHFM5bm+YSqahJ6KKbaU17LL7ezUW9sHbdKunL8k/E2Xt
	 BwJYdihxta85bNXR7Q/wnOyXTaJiZo9IdH2+AC6aMm059DerTGRqoc3+VdKPQV2ZbuRg+
	 ANe5NochBT+2bUdYQTmUhXxWcIn8ChiVz9fHwkGrpBDt3ktOLqzotq7PKUKg0+8R6P3Z1
	 3Ge100L+pHdOOMr/cb/TZ3jf1U5HB3iA5h/HaBeP61nyIKnY5qcNgj/TTIwXsHimUbI7J
	 71bNvRHNNt16Lie2dsEwQNDArJLeXWHKvnE6KcidTaERLt4dwyc7yJgePi30i3SgjKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985927;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
	b=a+xgtx+WAq3jvtBDVJsBYJFhKz8LMWcL3aVegpukTdaQmokrW11o5uVXy1OTaNEMiCxY
	 25czyn4bs9uOFcJezy0TTeV48aZ7IsfSIc78Px2CNRIJ9N0rdZzyL6yc7tcdtUX0iNAUq
	 LqQtTHc4BDKNHRN73SjaFWUJjlztw6R9QtwA+kHl6uMn6AtfGvJV0c8mLjmf329D/H8QK
	 dZ230abIAwi4Sd7g7nvKuY9Tty3Yh1Os1zBtuOGSUxt6TM2bMhe9OBOGG1fNZT2an/L/s
	 Mt89Bm8Mq/5XYgoHSxee8NCoR9OUNIAUiWX8O9L01PZ2bCiuMqIGYV39RmkDChWpROA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="JZ0SQ/wO";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t6sn5PJz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F20606A331
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F20606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JZ0SQ/wO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t6sn5PJz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796985927;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
	b=JZ0SQ/wOHvuWD2EIqPb6UStC3yqIPfynWgxT8scMhNilACCpleh+exVg4dJT7Q9witKliU
	hXlBESnXTK0Awe345YeSYN2kUg8T3TyR9ZSE73xQmWygXeWvg+jAFKqRIDezXuqLudCu5X
	EybFi8P68G4yihcoDnK8qlDUOSIhrpk=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-588-aWMbw4S7O7SNkVIKQqvDLA-1; Fri, 11 Dec 2026 10:45:22 +0000
X-MC-Unique: aWMbw4S7O7SNkVIKQqvDLA-1
X-Mimecast-MFC-AGG-ID: aWMbw4S7O7SNkVIKQqvDLA_1796985921
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e0af48c18so516121f8f.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796985921; x=1797590721; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
        b=t6sn5PJzCRtNc05i1LUpmLq4qTSOM+dxAk2BXWJoxtvjTw2OfIj7YmrR7mypytkMZs
         92dNloqAJ0/p6S8jR9OUTee8Zquz7RhEk/mE8XRCVbzY1L8xdI+GT06xHqcG6j5KOKJp
         NIwc7GKThlF7BWbcOVVirL+kLzdVdNVYPmKsKUP4uIxju90kbUcCLVvJQ5GX0awbGDG0
         hHQEpOkVPZA4XgXmUXSCuyNVP9LzlEMPJp2BWoJuMRs9bl8ctYlf9thpzXILgMIbz8be
         IWf+m8oHUj5wM1YDBQeQYYdRmON+9uyeGu4V27Yq+V2s2wMbWIPsGTsFn1DWIDk/d5SL
         q/Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985921; x=1797590721;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
        b=UeKjUBcXctlzpJj3NVm23w2JY6QT4aCzd1gUXO6Ua2TTrh8Jk63VXtJyX3IIfya/f7
         8lqgSNBrUsX6PmsQm4GKI4AU8mvtytpsYWxwQqteTKI6tKRi9ggcSkB6BPlEKkhBp+lY
         J2EB2hVbwKQxKRLdufbEUE9fcBRHRhQI4crZo2PUQt9dWI1exNHZ8w4oe3ijQg+gD2lI
         HeQKz3ndYpArAfNunePe0bnsxRvGX95N/xIEddsfS//4UMqAWpRE9g9Jh7QEGAH3Y74G
         eeJC65w1xnOyboyZbffGoMpWEH7YwfThqVtWIvUy52yfb5Hctt3ZuPSjwm/nUarvc2Rv
         WV9Q==
X-Forwarded-Encrypted: i=1; AL+hErHxmC0lMN+1vBN5M7+RNw7SrccLHIdgcrGo5vrtGHpKP5VkrKC1wAq3iSUQrksWBZ5RdTv5VDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzPujwv51HqdJK/HFIcBIEyb6Avy5YpedJKqE1RfOBNE/uv0T1
	V9ffFYBLvF08v013ZCC3iNRIgpyvhkimgRRiBrD3KY1rMkAvpL1tVV2Gtx+c4NVwfhrTfvin+OT
	g1jPhoaT6W/0wTHJmw77RI4Tk51Ml29LOKJtlpBDUNNmirNMgFfHz9MAjxg==
X-Gm-Gg: AZFdTZdPmkUrjpJrg3szHh+lEG7Wo22DpHL53IX4xZK4HoXDULgdyUmdWPtQVUNB+gY
	5OdNaY2ZGZ7ZCtmd56xEQ++IeU5Vic2wyBPCTVe3UI5AYPyFfe9rjwgG3Z84+TuE/j6Wzz1iUHZ
	m7nIVwT4mOsWZIN4PI5oZYY6mAmj1UGaibVe3pDTO3Le48qF5xzTzarh87rft784sVmfiufu9/K
	qOqfi2BOlCzDk9zazZIn4LFeR6V+tnW3uPsSeCuWzFYbtQ+cPuag1y7lQOgWe5SLBFHCksTm2QF
	iZ4ALyW20XZrHDRkDHHpg+kJ8LEErv2p5huWMqPk7FXB0tP2rUp7/ApHFKe1f1Pq0NOgZjOCSLh
	cwTHT+mSdB3m49p4AaLoEhFhqNEjoOXxZ1XAl/DvHTmCjTyiIK/2pVA==
X-Received: by 2002:a5d:5082:0:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4e33e3b41e4mr2860311f8f.29.1796985921067;
        Fri, 11 Dec 2026 02:45:21 -0800 (PST)
X-Received: by 2002:a5d:5082:0:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4e33e3b41e4mr2860279f8f.29.1796985920610;
        Fri, 11 Dec 2026 02:45:20 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b730asm4550116f8f.57.2026.12.11.02.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:45:20 -0800 (PST)
Date: Fri, 11 Dec 2026 11:45:12 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 1/5] vhost: report the IOTLB file as writable in poll
Message-ID: <axvTxr36JSN6EH_2@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>

On Wed, Dec 09, 2026 at 11:35:49AM -0700, Jens Axboe wrote:
>vhost_chr_poll() only ever reports EPOLLIN, for a pending IOTLB message.
>Writing an IOTLB message doesn't wait for anything, yet poll never says
>the file is writable. A caller that waits for EPOLLOUT before writing
>waits forever.
>
>io_uring is one such caller. The file doesn't have FMODE_NOWAIT set and
>isn't O_NONBLOCK, hence a write is only attempted once poll reports the
>file as writable. That never happens, and the write never completes.
>
>Always report EPOLLOUT, a write can always be done.
>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/vhost.c | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
>index 241a2e2a6e24..9f145a9dc7c4 100644
>--- a/drivers/vhost/vhost.c
>+++ b/drivers/vhost/vhost.c
>@@ -1790,7 +1790,8 @@ EXPORT_SYMBOL(vhost_chr_write_iter);
> __poll_t vhost_chr_poll(struct file *file, struct vhost_dev *dev,
> 			    poll_table *wait)
> {
>-	__poll_t mask = 0;
>+	/* a write never waits for anything, it's always possible */

nit: the write takes dev->mutex and the vq mutexes, so "never waits for
anything" could be confusing. Maybe "a write doesn't depend on any event 
poll could report"?

Anyway, I'm not asking to resend just for this. LGTM:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

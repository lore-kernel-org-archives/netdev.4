Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062017;
	b=iRNdPt7MiD7FwOv3e4FX6arGbsX6TUUhNaJTzltOb3SZcugowvEM/rYFKyhqySzrZ3x+
	 2AVnNr5Pb2+4YDx2m8UWQGuTgu22HK8IGtVr3rN8/YBZ41DJw2CB4+eaqdh5Df4WuRdpD
	 CHlOICKtDJz1BMj+zET9zaRTZyYCSyTgZN+T3kxn/ltukqsp2GoR50bHD/BgdJMrgWiSY
	 LaXFNGJqOWSgsSjI+mOHUOUFi6ifNLmbTcAG9nDaglQ4DA8yyD9a0B4vm04l1X8DzvU1q
	 HxVKlOrBHEK5+6VGRGRiZMSqr97UUKyJvC7meItNzOS4d9rvHpijr3bL+ssQXiUYBdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062017;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
	b=z7VZPYtKX/qgn0xCc2XPauxHrBs8mbdAFiHoWL3oClOsKHptxnm9wElTao4rNkuIvib5
	 lbjn5Tr8Ys7kAjvIugfsHYoYaQYyPyO5SxiRuvlhEimTfgevvipt6waScWs3IsNONk80l
	 uU0VkDNl7yAR1UkFtAW6wmSpdNwgHB+7oQLn9n6wju118G8EVBKt40Ez4Pc5j9bjmMBFM
	 xrkHyQu+TVzcTNPcIUzl2Nn9uQC+KHBvE3lxUAp5IiidynIHYBHtL2IzJ2Ceh+jpQS2eD
	 T5emzUvTU77iBxyrjUCJYvQiFmV9D8lQwKafCYvUoPBPOIspKPEmqQcsDWT6/QtXEZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="hEbba/QC";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Vye16KOL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B029606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B029606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hEbba/QC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Vye16KOL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796062017;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
	b=hEbba/QC9nCRkeyP5e5ml/fYG3nhCk3L7HbNfVqao9JYcEefOoroxOTXEUYt5AzONFWLgo
	4OkjLFi5IGI2MOg5N40bFQnHjlzXat9MUgho7elXqH+mxEcmWQxGxZ3uaxrOrRwR3YVfPl
	RsyDN1hJq3CdFhtCnaSMMf5kjS2mIhw=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-676--srJeqFSNjyKUHORC1QEAA-1; Mon, 30 Nov 2026 18:06:54 +0000
X-MC-Unique: -srJeqFSNjyKUHORC1QEAA-1
X-Mimecast-MFC-AGG-ID: -srJeqFSNjyKUHORC1QEAA_1796062013
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so6378934f8f.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796062013; x=1796666813; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
        b=Vye16KOLuA/XwTqPohmtSUc/CERiY/e47Ue/5Yh5lpHJ/DZIOQ0S/DJlUXeCPAWBhW
         gh8K88nXoY+QCwjF+coSNqSQEEM1u/nVk1KA4IVzAQ+gVLnm1c+VP+w6DYS4rdvGG/tW
         LxnOJRuQbvQ8GHhjRYf69HcElqmyP8CElZQqvaz8YkAtABVvjUN+Pv76nSYfR6Femv6B
         Fk8M7fX8r5H3ofyYvwUsQq83I5npeIIIaUjJg/nze8mwIthEPGpd8EW9l6vsunigtJbw
         JC8SyWRJH84JQHvOWVJU02E05LA4hH8PQ2fkj1xPKDr8HgedVEyA31nbCnl9w+MzCOkW
         XOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062013; x=1796666813;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
        b=Z62GdPszaGcsMJbgF9iikU67O+rAFVbb2isLpPNudQRNCSXPIdzxLTm49eQP2lx8UW
         K7rzlamUvLAqEo1a7LnWh+Beqi2U4js+Y2FvzbqEQQtslzJOFRM7QtZ3a10zY5za3+LR
         SrbtkuwU/Ikh/jeYRDAgtYCZymhHwvO3Kv+g27pYe19x1qKaFlba5DY7h4mMFOLLIVlo
         BsVQg8OHz753VkcD0d4kK7f8RdPwWi29VAH9SRj4ebr2VVfQ8dfjiALOR170lTe9UYw2
         emMTfPzmgb6IpO1NMQi4A1HCdzBh/qMKlu88lEJktYCoLFqLizH/R0157sXR3SOcYT78
         qmTA==
X-Forwarded-Encrypted: i=1; AL+hErH1G7tZ+VQX0P9JUxSh6DXKs9O0zaWcP/JyElmV9Gz45hXilQsciuwEGew9g/3qlDLSmgPzFPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+brd/VNWyalUdN3+LzhW0wtcu7yuG00JpBspayO/F3kgCyRfmR
	FxY39kJhlW82NZUF/zkjEvvuelzPfC7eO/CJVgZN6VnRSVKAC9DDNA9ujBzJMcOz6+ho+jMeNF7
	7e0CuxoAUx+r9rHnZZFgbh9/df00Uzsm61ERHKWzCrMyvdoJ0CWD7MF+84A==
X-Gm-Gg: AZFdTZdzcfcsSY/2E1XzzaegxYrgErz5+Iy7TGCH+zbs5Wd178BwGLXLIkKLH0GRnFV
	tcAN9bntlK0pdq825xL+ymRhfbp0+ZD+SnWwxm1XbAuZ4GC56Bv8jKnEvNy1em357eNoGDmadp4
	rtXXvvQUXAe5nMuIrt5t9p6EhFNSWMXBpJRUsDgtm66VuJylMxpF/nvaaqYQZfinmnSdjzvWwr0
	EHtwgZkTpObFtraNKJraGDxKeo/0ABdsHBdoFvjIKlqkwXZ27mZGwaW5a+CQ0pt5vuCBMb7Dt+V
	EyM0fFPqsDy9cUqk0HnF9L4NQV4RnUx63mgy6iX7OhKC/4ptsilQGoGHrTbYRWLsyasT5aA6YIg
	C3Bt0Pq2Me2DIJABafwIt5q8QObs2TTtKG6dV/FR0gqY=
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id ffacd0b85a97d-4abad5ac73dmr66911746f8f.4.1796062012714;
        Mon, 30 Nov 2026 10:06:52 -0800 (PST)
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id ffacd0b85a97d-4abad5ac73dmr66911669f8f.4.1796062012105;
        Mon, 30 Nov 2026 10:06:52 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm65367744f8f.4.2026.11.30.10.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:06:51 -0800 (PST)
Date: Mon, 30 Nov 2026 13:06:47 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org,
	virtualization@lists.linux-foundation.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, david@kernel.org,
	elb12345@hotmail.co.uk, eperezma@redhat.com, francesco@valla.it,
	gubin@cmss.chinamobile.com, jasowangio@gmail.com,
	jhubbard@nvidia.com, karthiproffesional@gmail.com,
	michael.christie@oracle.com, oss.patchbox@gmail.com,
	sashiko-bot@kernel.org, shakeel.butt@linux.dev,
	shunsheng1218@gmail.com, stjepan.poljak@gmail.com,
	syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com,
	virtualization@lists.linux.dev, yigejiang86@gmail.com,
	zhaimingbing@cmss.chinamobile.com, zhaoguohan@kylinos.cn
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
Message-ID: <20261130130622-mutt-send-email-mst@kernel.org>
References: <20261130105008-mutt-send-email-mst@kernel.org>
 <aw20CBoztBUHo2O-@monoceros>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw20CBoztBUHo2O-@monoceros>

On Mon, Nov 30, 2026 at 06:40:29PM +0100, Uwe Kleine-König wrote:
> Hello,
> 
> On Mon, Nov 30, 2026 at 10:50:08AM -0500, Michael S. Tsirkin wrote:
> > Sadly, a bunch of issues still left. Working on testing and merging.
> > Notably vduse is still borken, and v3 of a fix just landed in my
> > inbox today (/facepalm). Doesn't seem prudent to rush it in, though.
> > [...]
> > Uwe Kleine-König (The Capable Hub) (1):
> >       virtio-pci: Drop inclusion of <linux/mod_devicetable.h>
> 
> While I appreciate that my patch goes in, I'd expected it to be merge
> window material and not go in this late in the stabilization phase. So
> if you respin before Linus pulls for further fixes, feel free to drop my
> patch. (But then please schedule it for the next merge window :-)
> 
> Best regards
> Uwe

This?
      virtio-pci: Drop inclusion of <linux/mod_devicetable.h>

It's trivial, I don't think it matters.

-- 
MST

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815215;
	b=QoS5rdpEaRNOUAVbNUbjn1Jdfrv8Bp9cUDSSFCiryORqWoK+gKAEzDkYhx0F1jZd66ws
	 rbYP/OOs9rsoTvgucQ9arXL8HxPB+63ngfB/hStJW4urJPIU5NnRtxWM1lMGqB0/nwiJ5
	 KtUKfcCDSiOI0zTqoLsg6rMF51Cuzdg0L836f/t1miU3ERNwyKUNAyyQYKFJiuX1Xa4dd
	 +tC5csHK4iOXjEl3X8g47mCOONz/y3Rme5yEG4Jakd2Lme4oZVdAEBCGYmrTxyvx5a+1f
	 tN+JxL9+DYBZfclMKfcFAMltIeefySF03Ua2NjRecvLKiYKYHAN/AcFqkF/0rTAlkVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815215;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=cERSGZwZJGM1Sh0RTWP6gm2dJsfyEFP8NWQZnRioxnQ=;
	b=uJ+d5AU1LfaUsmTecXrNTLp0DX+urk/+PnAEqRynyd5k35qHiR/OW/pyH9x8vpBRveeu
	 V0KqvtVlmvZi7t3gGg0Jy7W60A9NyqgNrQqxnVAyqPaYi5rHcW+XTczA5JlyhTYbAG9c9
	 BbomNQxFHcn8BQBPW6QxClEv0wwSqxuSy0DaItUYOOcn47K0aUUKFLonHhj0ikEB+Fpi5
	 +rE/cZAK1tAoh7Qe4rMtLB3ISsI0UWJmIMq2vkIE+eeecdbLI8GdWmJiOayi9KjcIOIAV
	 TIisbA54wLkNJGpBEcZhXRorMbuEef8BIzY1jNeanB/9QrVwICU/w7NFl3jhLPso01g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="E/dxQrP6";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A19B606A69E
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A19B606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E/dxQrP6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cERSGZwZJGM1Sh0RTWP6gm2dJsfyEFP8NWQZnRioxnQ=;
	b=E/dxQrP6CDiTmDhGXBK7iMnHJIXLK6ZCyfDcS+i3zEERW6fHveVmNlffRCsn0d93DVP6o6
	xWalHl3orjyZF+Zl9luEiVSerjq85iwt8ezWaW6iruij9mrlVUvHeEuPIqZWusH+AJrqwb
	HiEVNpgAgnK48wJ3s33Z740mlteEv9o=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-589-UxUKal15MCW-UrqwBXZKyg-1; Wed,
 9 Dec 2026 11:20:10 +0000
X-MC-Unique: UxUKal15MCW-UrqwBXZKyg-1
X-Mimecast-MFC-AGG-ID: UxUKal15MCW-UrqwBXZKyg_1796815209
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2737819D2598;
	Wed,  9 Dec 2026 11:20:09 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D9F84195605E;
	Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 10/10] ice: fix unsigned stat widths
Date: Wed,  9 Dec 2026 12:19:57 +0100
Message-ID: <20261209111958.1145471-5-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256175@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-11-poros@redhat.com> <sashiko-outbox-256175@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On Tue, 08 Dec 2026 10:22:03 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can widening tx_restart, tx_busy, rx_buf_failed, and rx_page_failed to plain
> u64 introduce 64-bit load/store tearing on 32-bit architectures?

tx_linearize next to them and all the eth_stats counters are plain u64
and are read through the same ICE_VSI_STAT() table. The four fields now
behave like the rest of the VSI stats.


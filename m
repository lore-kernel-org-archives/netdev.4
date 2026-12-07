Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629908;
	b=pbOD91r9k9QNj4LRztw/VRf91qpcthzInSp0ixC5v6E4hLPhwfs3ugQnEi6FQi6JztZK
	 RaLI2KmMpNIugmHQ8Lx+FbivFcynKKWuaNZRb10YCqkdXkcepOAnoaHNz9XRODhFWs1wP
	 9Re6fI2U/D7s6raIVavmyBOHUjF97goc20K6uxPk4atIv4GF6UaKWG0t3PAzk3UP1kD1I
	 1p00ewaJXYWhHGPTlWBsbsJRPyNe1VdfZiXpwLiXmxg7tLL9+U81cvE6/lfYvdGiYWhsO
	 fpK9Gyok4q9J9s4PKJiCls0ZQr0/0v3pTFWJtdHqukLA0yBOQy+tBtBXT9coKoCsnzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629908;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=7mPZbvXwOQcCVUgjTnYifonfQHK1grwpEQECAD1fmFE=;
	b=RRz8QOPWM0cAppHMICduiNyRuUIGMBkTzlbtJWM35nTmmR3h+aSy9BqEax473wEotXcb
	 TsPhKPAaT7eaTX0gIS4BGoqPhzojg7Z5i41jE33POvKaVwhyS6Z2Fg6+DPLzGK+FekLcC
	 /E0I/P4wq2A5Qk7cQcR5yin1ao15uNJEMv0Ta3vot7QuEz79RYhi+R3bi9VYfkcvY9Q/4
	 FNDGtirXAfwV/TEDr+ZLyUTvpUyYLmHHv5NfNJlwtwIdm9obc4wVQWOcJEPRTx5CfEYki
	 sDleIa4O9+SIShGHBStJIzo7y9XF9QrQpOnXmVJJuNwBnVAvB01s9F07exJGegVLCVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eyb1hx8O;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A76606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A76606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eyb1hx8O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796629908;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7mPZbvXwOQcCVUgjTnYifonfQHK1grwpEQECAD1fmFE=;
	b=eyb1hx8OHdfvEwzrLXpJLs4Hr21FNiuqeYa2zrl+LqS9q+z3MWhKT+LpI4j/slLN2pP04d
	B722/ufM4rsOvCn4lhgQY+e6NpCTi2MWF0a7mgJbWQx3lV2XkjE5X+pNvOilWMjKy/26lo
	9Zu+1xh6F5oeNmTiPaoXnx3V2S0AeZ4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-35-ADENgFY0OaKC0ycj-TfyFQ-1; Mon,
 7 Dec 2026 07:51:42 +0000
X-MC-Unique: ADENgFY0OaKC0ycj-TfyFQ-1
X-Mimecast-MFC-AGG-ID: ADENgFY0OaKC0ycj-TfyFQ_1796629900
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 357CF195C272;
	Mon,  7 Dec 2026 07:51:40 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3988518011EC;
	Mon,  7 Dec 2026 07:51:35 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: Petr Oros <poros@redhat.com>,
	netdev@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	shuah@kernel.org,
	rdunlap@infradead.org,
	jani.nikula@intel.com,
	vadim.fedorenko@linux.dev,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us,
	ivecera@redhat.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v6 10/14] selftests: dpll: add pin frequency test
Date: Mon,  7 Dec 2026 08:51:04 +0100
Message-ID: <20261207075109.961071-5-poros@redhat.com>
In-Reply-To: <179631217029.3146.839603646090989679@kernel.org>
References: <20261202153223.2725780-11-poros@redhat.com> <179631217029.3146.839603646090989679@kernel.org>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Thank you for the review. This is the case the comment at the restore
describes, and you are right that neither guard catches it. Nothing the
interface offers could. The pin advertises its current frequency as
supported, the core never hands a write of the current value to the
driver, and the driver reports the restore as done.

v7 skips the destructive set on such a device the only way a test can,
by the driver. The frequency test leaves the pins of zl3073x alone, with
a comment that says why, and those of a driver that is built in, which
reports the module name kernel and cannot be told from it. Returning the
error of zl3073x_ref_freq_set() would turn the silent no-op into a
refusal, the pin would still stay at the target, the driver cannot
program that frequency back through this path either way. That and what
the driver lists as supported belong to zl3073x and not to the simulator
or its tests, so I am not folding a driver change into this series.


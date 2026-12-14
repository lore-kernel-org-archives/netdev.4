Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283326;
	b=eEiYzq+lppTWdGKSgUFxW4OKJO3sRdLlMnJTj/unIVoK9jXHCWIiOF8BhMsoUNLaZWw0
	 7V8Uq7twOl17rlfget8TnisIedm38TRiP9LDuoO0YxkBlAOVbPunGCsOEzAtLcLrHRRt/
	 GBReJW/es/dkFLSXzUG/FdK3pSBB5H4XEW+ogCXAhUX4nqRxj0XAgG0ulrnI3Ye0yAlUF
	 DvWRDiGMUqD4aMUswvbE6iVFe2teujZ218TBQ31QJh2ps+JMYVZL7zrS3Jh/jqmLaK6ip
	 CBCyIlWktny9gvywVn7FOYLuOnAaK7afns8py0U7biwWxqDE78IgDzRB8PH/V7iXR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XOUgku/7D67aogmxfwaS1sFs0Eek79ayZKUmBT4CAJ8=;
	b=vQkpU1O3PO178k/jzk/MV5hWpURGVzoe/m+pPOn5FXb+9JAkA68uIvmYWnHPUWVoE82o
	 XQ33tHCQ7c3LwL1wdUN9IjizO6vx7vgikeEY6+4avmtuJh8hw7rhXIl7+d0tRSp+e/aEV
	 MnV/2GSg7REH1UuBglrPONgysjjsbrzTzYzwoFHi3A+riQ8tTQevEzyTqMjCqvh8ivEwO
	 y5A+p7GmHgGN9Vm7kU/K/WuR4mfCwqQE6riz5agPt84oMsf9N7+dW8gHhW6bt5WCvIHhC
	 aOHKSuzuzFCKAkq4sNMbyUmlCZjmsWj0GuQNu6YPkpcOFJI5SrTt5ead7McfphtOYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Ls5zNjes;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA1E606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA1E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Ls5zNjes
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so5567810eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797283325; x=1797888125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOUgku/7D67aogmxfwaS1sFs0Eek79ayZKUmBT4CAJ8=;
        b=Ls5zNjesloRHBbFUv8a/L+0o+mBUl5O4pTURV0+paBCPG48qE7sd1FbFFE2/EXfoOU
         bPM8+ebZG6XGyioJUQ8zuYCn5OQjecKXHaNDeNJpV8mw3w2uFGshM7VQlKa9ug4gjJnv
         vqqO1Hm1bb8C58u55S4gRYhfm+yGW0/Wh06n7liVH1R6yUhnpT/3VeG25eG7oe8KC8Ms
         /x+ReEnRzmpf4o8QEZqdaiEnbOL+nM/ygLBuCsVL4suho2QD40yIHjGzaPanZQP4FTdd
         yqnCbAYi+opA6yISMqPNnEvSbjKtWcHPnUklCOXZEpIhlZ9/57BMFg6daMsQ51gFGtoR
         OYPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283325; x=1797888125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XOUgku/7D67aogmxfwaS1sFs0Eek79ayZKUmBT4CAJ8=;
        b=nSVQKAlzWC1aXQnXZUUVLRJroGwP+ig5NLg4Tx6tejfqHoz7weum9dEGv+VP8vHCyS
         WrlkdoSjWvI5Firn1jqsa2E3qvqxgwFQ5PvSIC3c3AcE3XNZbRzoRp24SU0oa5twGHYm
         4HvrQQguuSmXyjcWqsLiRUXxh0jBsxmhsUGEiPn6BYE9sb/E4k8AyK/Imy9Me+JNHSVb
         EDE3N6O3Z0BoHaYRZGzYaBO8uvrElnLSEKbGNDY7UJoYeyTuBtDUmW1xEPO3yEyEbLfn
         ojq2QagIFq2wDTXLG4knxj3fIW0kCDK2Hv3U0wtiR0gWfvkaqZOCdgD7roDmbgIh290I
         iadQ==
X-Forwarded-Encrypted: i=1; AL+hErEc5vJYcaxfFKijawUpTGc62H2kCLi7LD64tzQC7O51H1/RX6j0Oj/l5y1zW3Y9G9IyAxiQoOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwjeZMQt8QACE0HDx3FPwyjEAWxlH2Fdes9NZlt0N3Gl4vFBMQ
	rYWBV36lUbeGwj6pInOwO5yZiSQQiZRA7XskAGF9lsb9Hg04IjwYmr/7Z2MFRl2nu7A=
X-Gm-Gg: AZFdTZdYR1kTXS9VDIXqSvRGi2aQ2DcqJD5hmQFh3nyrVVPm8ajLmYdU7DjwSmOO78N
	Px4Q0buf/EFtYcyX5sW7gomFSUGrZWTz+1d2mKl9Mleg1XpTvRQniKu3+kRQaUd9b4A87JxXeaR
	rApZae8RqlN1glNa1dlHqwTLgu36+O+KprEx1byjM371lFObeh9gMaqJYVFXEcClRVtCJQp+O67
	Ievh7CPnDx6fl92zBdvXUFAnZ+EIj4O1D72xR8dwb1iYmBX/fDBLhpHuUR0HNUqtn2h+IBxaTPR
	qLAFglPfjHM3ij/yCh7Cv0hFdloyLP16+Sih8n1TxqCuTs/hL7eOqIIODgIOoLbVguvZex5NV9C
	45kvycCreiQ4/erg1nE9XySeuZZ0YoJmBNhmYW6b3s3R8gXLFbx9z6FFhpy9lpwK7Ich8piyfCv
	vkLAsa6a6OuoVW+G05guNPRpfoH9sX+mMseo5nrCGY19LWMcXoE4Rw2JstUHmY3ACoWlPmye01C
	rmxYs8iGVMmwMJaxfGF5IYNBiSEqHqF7/ZHc33pf/8fSpz5flYF0kgpQDa802yJG38BzSZiJwd0
	jCo6nQoiD2cdDCVGXbFY5+wFID1r8qCsW1nRuVi50Jo1Li0NMsWjzNAAi2fDLN63R3J6swjZzsS
	emhGto4ujctqx9G3w+uF/UBgwjcE=
X-Received: by 2002:a05:7300:b505:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-389f63c86d1mr9909263eec.17.1797283324834;
        Mon, 14 Dec 2026 13:22:04 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm33359968eec.4.2026.12.14.13.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:22:04 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	willemb@google.com
Subject: Re: [PATCH net-next v6 07/12] amt: send the AMT gateway control plane over IPv6
Date: Mon, 14 Dec 2026 21:22:01 +0000
Message-ID: <20261214212202.1962680-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179627240022.3146.8274048803110548214@kernel.org>
References: <20261202043200.286260-8-omar@blockcast.net> <179627240022.3146.8274048803110548214@kernel.org>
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

On Thu, 03 Dec 2026 04:33:20 +0000, netdev-bot+sashiko@kernel.org wrote:

This is deliberate, and 2/12's message says so: control messages pass no
netdev, so they stay out of tx_packets and tx_bytes as for IPv4, and a
drop after the hand-off to IPv6 output is not counted in tx_errors.
udp_tunnel6_xmit_skb() returns void, so amt_send_ctrl_v6() cannot count
it itself; the only way is to pass amt->dev, which would also count every
Discovery and Request as a transmitted packet. A lost Discovery or
Request is retried, so I would leave it.

v7 adds a comment at the call and no code change.

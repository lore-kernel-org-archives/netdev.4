Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594045;
	b=XZIAiDlCqQPFTrkFdAuvlyzngaOnN2HATFW9W8D5WrjUmddAMBvusP/IPM0Go8jFIbtJ
	 vf3mzJndd61Y3z6NiEDGSQhhc3dVDFcjwoASYjbTuAe3PCLd7Na/hunSAlWwvnY5p3WX/
	 8lCrNCjnJf70cotLisUiQtjIIWH4wHuxLEnQygUikd4IU3q4dm2MYjfACsiTZem2465w+
	 EMrjVVSN3riZT2iv1csnUG9TUji56RmPvFlfdrC+NDbsdv6mUNlvbnffndFxlRVwkADsa
	 9G2e+EbNlP8/nWSOuDDdhSc/q84SVL3tt39DAMO44tpYh0XX5uOZOXTF6xlSfdOdQnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
	b=NAe1kc9hPxQtjQiE2GjyVGWAYvzS7uqr+wrRPPJfSmWHI/DNmPc63LocXua2iGuS/f8h
	 1PCblDCi0l8QSJOvBVG9NASxUeeU1DEPDa/fe9790wr7ldy8itw39sNyg5evmNYQkFVA8
	 uGaFDvYfNfE5cYdQR8kqtMpgsDIuYkdsTR+FnNjDqHaFE4M/OekJcXsfjS/2TKL43bCKW
	 /6OLYw02NUnqujfrEIlQ3o2tJpbnpE8aQHHwxRqHDfEDNn/4TOCsPCQvzA3vrmRpcH/e7
	 QTqUfvRORx1i4Sse5C/DN1QXwgh8bDCKadpYrYJnanbbCVUcZAzidlxy15+E3lZFIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPG+5YbM;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E71D606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 21:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E71D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPG+5YbM
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2278088f8f.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 13:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594043; x=1797198843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
        b=hPG+5YbMMK5ZlfJFedT/ZPVax1PWRUrNri/28ZogEuoP1Q/cKrBRoylY4X3F2trspk
         R6AcsDmMDlIIXuKdWmBVXv3uF8Rffm9L+21+aURril8fZDTH+ZEB3jX/nnRA3WF9qPSh
         zfJ/gYw76G1iCZ6ZY0N7eyfj4RQguEfeCANXPB06zjOJfKJLPFYIaXcAPXoMXOZG6EHn
         8a0IgNMk4AFFXcShuncOA2kkhc3iDEr3ez6RzEbyuJdjuIZFvJzgEKWp1AlK7vB8FY8I
         qfGe0pkNqlkOsYdGPC9bLkMiwPc4Ae2ZFDWEzCEleZnI2j7BnqFe5IONCvh9Lfy6u8dj
         r8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594043; x=1797198843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
        b=l4v9Pl+ounXOhoI6d24S80oDiPwqQrJDCKot9uw/hsMO+a7sJHs2BTZqKFzKpRNZFW
         h9ySYXmi9ouC41bfan/lhq2Y8wsq/vraSLXUxdhVqPQvsWuFhu7/lXGimeCcwRUHks+X
         H6jnhSumWO/Naqa+0/cLfjpdwDvwu5Jn4I9mo/xBR991tJX0HmpT0mkkCkhl9dM3BlI+
         cJ1JiYDjiFyw2tyVMVqUPS9FK2CMJrLONY2J00iaWEmk6w5wMx0v/6IcnY25UtYNaRD3
         7jaupZR3DfLN8XzI/tV7jEvN+Vs6NwMun9Io9T3lNRB14H7CRf8DNJq/sPV/lf0GshHh
         kU1g==
X-Forwarded-Encrypted: i=1; AL+hErFhlfF78i+ab/WLyou3vXd5fUiJhZWMfZDgT/og8VD7FllN/5fDlSrby3d2BfiAzZsUj2rirv8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+O8qCYptH81B32ep5rRYH+TPXnLzL091DhC7bGXms+gY+iDUTy
	mi4yPxk3ZFrGLdEZ1wIHonRVZ5rCBRR3HV5SGAu3umppwuA9b4Y2iOoY
X-Gm-Gg: AZFdTZf9T1ZsGPEeP+hXVpgZICPmU4LJIW9kt+FlMDsuPO3LyS03/zWSRx3cIl9dycf
	F1klBLWJ2KCUzi0lg2RdaEAr0MbCiuNS5Sp4QkBoq6xC+YBX500BDVM5QQdl1Q30lqxEnydQDkS
	7csSdOfTi8mQJxIpyllvijywcFPeP4uUkZksej6K9zN66AXJ+rzo/xlLK0355/UKKQo1a57AcyK
	TN4+xwoodyxkahoH05JwuzwAoAZ/A7WZnqTq+AvIaaSX1Z9FaS7jALFo/aQxLfusb0TbLfMF7sM
	Yi0WkQrrd9vnx3ReUKh+7eP1szR6huUGE5FiXdtiWzEy1Kriq9/tni0V3Nge4aMfvqQwWVIC847
	+o8R8tpJGzJw2nE2OYCiD5eRTtEeH60hPLs6I7HPd5QdQ++ZDin3NMLnxdAVEOcvPJVGwC/+C7l
	86Pnhkhxh3gJx2l/957Xn+j0RkEuzzk2mGWAYtfsnCeVwwwqAYNGpah7r6KNcyhifFNLhWu6R+F
	Tbz7JpW+Hids0oTR+AAzqasSYFEy8XU8sLuYAKXC3316RgTsb4CVgttbeal9ziVWmHBZAtbBhq2
	QZCPLnhECf2BLixMrMf82ZZfMoEyq8J2v0vPfcXCcO5mX4UZXLIFjtmXxlIWUATP4HJW8WRiB+9
	T
X-Received: by 2002:a05:600c:37cd:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bbeb8eca86mr173854105e9.28.1796594042752;
        Sun, 06 Dec 2026 13:54:02 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm372300585e9.2.2026.12.06.13.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:54:02 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Thomas Walsh <thwalsh@redhat.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bernhard Thaler <bernhard.thaler@wvnet.at>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag on refragmented packets
Date: Sun,  6 Dec 2026 22:53:54 +0100
Message-ID: <20261206215355.93487-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206193504.256703-1-thwalsh@redhat.com>
References: <20261004212429.3648-1-parri.andrea@gmail.com> <20261004212429.3648-3-parri.andrea@gmail.com> <20261206193504.256703-1-thwalsh@redhat.com>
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

On Sun, Dec 06, 2026 at 02:35:04PM -0500, Thomas Walsh wrote:
> Prior to this potential commit, when bridge-nf-call-iptables=1 and
> bridge-nf-filter-vlan-tagged=1 are set, the first returning fragment
> was untagged, while subsequent fragments contained an 802.1Q tag.

[...]

> Tested-by: Thomas Walsh <thwalsh@redhat.com>

Thanks for testing, and for the report.  That is the pattern my
reproducer shows on an untagged port.

Pablo, Florian: the series still applies cleanly to nf/main, where my
test still fails without it and passes with it.  Is there anything you
would like changed?  If a resend helps, I can post a v3 with Thomas's tag.

Thanks,
  Andrea

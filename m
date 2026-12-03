Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305941;
	b=fZHDhB6nA/Ta3+d1akfyVpnE+a1axxOKuxdvw+E3SQ2vI/9ypVXUPafKivuGw4asOciM
	 OyVAnPpsklXjQOBLawUy+8p3Jw+AHm8TzC7U9Kbya0daVnn9Zi3ScPTbMF92TLuNxNJRC
	 mGfmq2gXfWKXPvG8G5dGLLtsJ+Uq35vwqpFGFGquiAhVxqqyEks93IweoJdft+V39gfe1
	 zcd69FnP9wu0CPUkUz0D78EdRk4QpdVlKgFtGHMGmxe3UDa7eFZNkLUFL66udKO08dfJu
	 AYDYsvG+peXbAqajzECY0KW3zj2sC05pHU54n3b6ms026fTwkF7rsl0mq1x3fcigeJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305941;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/YxSVQRG6Bx7Ixc6n39TqSAAwOCG2ipoA7vaEo4RQo0=;
	b=CH92/6B3lZbV9kvGFZGlS3VpgiUJPWDYTT9ACof94N9EGn0EI9O30nm6SbU3qokl3Pj2
	 3TgUAXjW0kx4bRtlM6nZBftHOJM97KJUFPtNTxApVUGX68tviSk0wWnCae+fya9XuzWVW
	 MwY6c3jLbB7NH4JlBF7q+Yg1AWTfpJJw0cTT2ZjjHnfFUa+zAyqkWqC1eLFcCr79IUY2B
	 OIKkK6a56Wuam0hsRuL+JqLryMz8qvF75/XjCbandmaIAltEpXZEPEq6xhT7m/+3MgTGN
	 mJXKyuPZjJ/GJ5MwNYKCeB555K05Y5UOuGgvxrtfuqxuXZ5S5dEZ37DOjgf7JHAPoCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eNw2KEeF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G7qCjDRb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF2A606A33C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 13:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF2A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eNw2KEeF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G7qCjDRb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796305941;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/YxSVQRG6Bx7Ixc6n39TqSAAwOCG2ipoA7vaEo4RQo0=;
	b=eNw2KEeFzT3WCDcGOfku42Pvm6VX8pf74oGSeDMcdyY3IXxXQtpmkpM0RZq2E8wxzNx2P0
	1BPw3H7kr0OqszqNyA2WiRNsjNtJwTGaTocOzEFeOetKCIgX1e6SwKJq4X+CH3NwzbTHB5
	049MuyvBa8FhM4ne5xHkf5sjuMfC4do=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-209-dgYv6GjmN22spVgdB34Avw-1; Thu, 3 Dec 2026 13:52:15 +0000
X-MC-Unique: dgYv6GjmN22spVgdB34Avw-1
X-Mimecast-MFC-AGG-ID: dgYv6GjmN22spVgdB34Avw_1796305935
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb8ae35aeaso120154945e9.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 05:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796305934; x=1796910734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YxSVQRG6Bx7Ixc6n39TqSAAwOCG2ipoA7vaEo4RQo0=;
        b=G7qCjDRbBG1qzYcbtnxm4HicRD6r1ZsF2/Go9FP2rZ8sCy2VpvRrPI6NbxOJbUmlf6
         TrZj29XcaCsdpTqcaxFGCsNgzzYUNKpyTbi7s3ZstPJVp18NeW7+cRBG8aSoQxpPsOOU
         w7wOAMWE2SijguY9xE2SUXjuXFRPPrgs/OF2zG+WsSvKqzv1i7lC2E+1+RlJ8XFChmDC
         BFaFRPQ6ge3TRiag69rIx4KvL9aalaLBXU3VZrUJITC6vywAuCApWqnI1InHaNo/HUCe
         I1M1mMMf2bP8yAKq7QTDZZdKymOtlBR82nAIkpZhe5BPgJfB7uKiatheCnk2PcnWjPKL
         oysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305934; x=1796910734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YxSVQRG6Bx7Ixc6n39TqSAAwOCG2ipoA7vaEo4RQo0=;
        b=13UIvSPeLVhL1WrdyYFJ5YQZhuZAEO8A00uJH4qLoLF3327av00J809Sm7ZJ2jTVgp
         aurEmxQe3b++LkecSNilsqYu3xsc+KJLpRm/3XTBX8J/h9FzuCW9sGh66Ne/rqxq5/vg
         iqD1oSv87yq/pbExjUXojbOUAucMlAUcaDg6mRsoFJZVzy8qKqtXP1RnIxu1DEVbWKCi
         60eEWTXmAI2rQcBssBfUsWObuxeytPl6DH1rLAdov3nuKaPGbnBuv7Ygb8BxvW6cl5v1
         avYdsxCIpAcMLjQE8K3HqpeTGH8oSJ4FqBxuAnQnTc2a1xqdTZ+FrzBDEP5TM89MiDd9
         kRAg==
X-Gm-Message-State: APuU4Z+b1JcQL+1kJXpHZsYRyaoMQ4m/B5oB68sGksJzWYfN8bTTV9W/
	18bkoO0r3r0odVp7Q3stl6Pv2dLJ+wbjGt2lqHrLvrY+vvLNrWqqJWHP6r6GlrxkMviH4e+2Bvn
	p089BV5+7DK7ncBBGwHs7vumD5JciBJUHtRIvCc2knIgbio37AQV1Bhu3TvAn7sQueNUBI/c6yZ
	Sx7zNGd3FA78mQ0HkhLmeBoUfw8tU5ETGvyXsD4JB1
X-Gm-Gg: AZFdTZem1Opxeo90oWTW+REzAKRuB5aBW1b4CzNRvM3AFhR7DJlNXodjvpnKrNCUqGq
	0MgewFnjw1/n+HT6waMyBB8tm4G2sTDK+9lpGwm5k7tgkJ5IDqntJbgpxHP9xh+gNMswU8N8MHd
	U9JHFsLvqf/b8qDZLHLwwyNKPX2zMpZRsGTgMSzCNsnFWyq0eafR2ztT7HPFacUKF1+jSZJW4Ew
	be/lqacMK3zSEk24iSXvybmJSnCLXLpLrTsV5Xd3JwqGsL/UaOiH1XbpoVkxPx/O1il81cKPMyw
	DTS9FaizhRvRPUefYaSVe+CEVDvmdN4ChlGzpr0hcB7rFceaEiYgDuE/OiwcgagPSj1/UMi23Zy
	BtsoOYLbEroGxiw1HdSfD+udgCpjzHPeg7ZTL4h+rWXGQctHESbvlGpQTULuEyvScTB3UYCDxgb
	KB/SE=
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr1075172515e9.11.1796305934541;
        Thu, 03 Dec 2026 05:52:14 -0800 (PST)
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr1075172015e9.11.1796305934152;
        Thu, 03 Dec 2026 05:52:14 -0800 (PST)
Received: from aconole-thinkpadt14gen4.rmtusnh.csb ([216.212.39.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c77sm83974435e9.2.2026.12.03.05.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:52:13 -0800 (PST)
From: Aaron Conole <aconole@redhat.com>
To: netdev@vger.kernel.org
Cc: dev@openvswitch.org,
	echaudro@redhat.com,
	aconole@redhat.com,
	linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>
Subject: [PATCH net] MAINTAINERS: Update Eelco Chaudron's and Aaron Conole's email addresses.
Date: Thu,  3 Dec 2026 08:51:26 -0500
Message-ID: <20261203135126.3842055-1-aconole@redhat.com>
X-Mailer: git-send-email 2.56.0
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

We will use our ovn.org addresses for future review and discussion.

Signed-off-by: Aaron Conole <aconole@redhat.com>
---
 .mailmap    | 2 ++
 MAINTAINERS | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/.mailmap b/.mailmap
index 21af99838271..aa2b1f37b79b 100644
--- a/.mailmap
+++ b/.mailmap
@@ -11,6 +11,7 @@
 # Please keep this list dictionary sorted.
 #
 Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com> <quic_aarasahu@quicinc.com>
+Aaron Conole <aconole@ovn.org> <aconole@redhat.com>
 Aaron Durbin <adurbin@google.com>
 Abel Vesa <abelvesa@kernel.org> <abel.vesa@nxp.com>
 Abel Vesa <abelvesa@kernel.org> <abel.vesa@linaro.org>
@@ -301,6 +302,7 @@ Drew Fustini <fustini@kernel.org> <drew@pdp7.com>
 Easwar Hariharan <easwar.hariharan@linux.microsoft.com> <easwar.hariharan@intel.com>
 Easwar Hariharan <easwar.hariharan@linux.microsoft.com> <eahariha@linux.microsoft.com>
 Ed L. Cashin <ecashin@coraid.com>
+Eelco Chaudron <echaudron@ovn.org> <echaudro@redhat.com>
 Elliot Berman <quic_eberman@quicinc.com> <eberman@codeaurora.org>
 Enric Balletbo i Serra <eballetbo@kernel.org> <enric.balletbo@collabora.com>
 Enric Balletbo i Serra <eballetbo@kernel.org> <eballetbo@iseebcn.com>
diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..9dfda6cf2ba1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21109,8 +21109,8 @@ F:	include/uapi/linux/ovpn.h
 F:	tools/testing/selftests/net/ovpn/
 
 OPENVSWITCH
-M:	Aaron Conole <aconole@redhat.com>
-M:	Eelco Chaudron <echaudro@redhat.com>
+M:	Aaron Conole <aconole@ovn.org>
+M:	Eelco Chaudron <echaudron@ovn.org>
 M:	Ilya Maximets <i.maximets@ovn.org>
 L:	netdev@vger.kernel.org
 L:	dev@openvswitch.org
-- 
2.56.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007763;
	b=EQUFVg9QKCJ14dn0U4QVjE7+U5RqKBdM9GeDUpeolbf/cPhyUlX2jpIi74PyEFxe70Ob
	 89YEFVjwjq7YoZhrSCsl9MRIA0bNz2ZyQfh7vUlbMfZHbmSAUXyneFoDYDviJFw1MhAzr
	 p8hx/3E/l040/yBj+lIEWUHBtujxZi5gDeZMOzSt80gCEphJRhgPimFst9CYrA72/iSUX
	 bWt5rSHm9PbB+BYXkzVCNlb7YzBqvtaa2ZZWexvbYeOPaHbCrK/c0rYCRpgHFI87AXmBb
	 8nMolG4m6Z+vDY4D1LIayj5NH2qDOemKWfr+cIoysBqAFkIOMEKjAU5dC7MA7tiwLrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=stDU7eVKAsenV7XqK3EQJsuIqaGE5g2JAPMGU3tkRMQ=;
	b=EDnxZ3NZuHkbcqKO/NSFLv0fHxmTsmZdVSB+9dvLzQjFjG3HhL5grpsjcay7jpTPqMIj
	 Je0DjIp/YXeAbPtJ7bi2wOXOTBei2xVRja68eSTmmYGMDuk33Dq8LgppoKkCiJwfDZvcL
	 DqUo1NfwX+4jat77ymKzGKe7CHFhoXQdfV++Thd1ZO6duPPyBpkkfG0XilZkyc0CvVg8F
	 +fuCvIK7CLQL7BooJQbd3GjDS4iDphe8401jgWbt4tz1K3qV7z4X0KY66tBZwsufhfYd7
	 4UBEAnrwIwKYSiMSsDo17hKrqgGTGIP58+cDxihYkiouvxoadSKLh3uI4yi3sSy4TZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=rWOZ+NKB;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B38F606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B38F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=rWOZ+NKB
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1aefd1bf74aso5948004c88.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 19:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796007762; x=1796612562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stDU7eVKAsenV7XqK3EQJsuIqaGE5g2JAPMGU3tkRMQ=;
        b=rWOZ+NKBbPgg2oa7K/Sn6d/V5y6++k2f5KCdIci1RkbNLpJk0ZH1lNywKWpUmtSnCC
         Si9N7NkCEwIWogbYRb7M94dtZht4esl0UQcZ0LL/n4aR1RJZ/3JbZBo8eslGKXXKF7NS
         HSEs5baTPdoOEq3aoppEWbCk1s0StcvalaYK2/FG8zAnv7QuZCEjo85gQmSwk/bP6xIm
         Nx+y9DYuHS15fu9tDkZraFern93MneWYxghH3/6vYRAIRmvYbsmjfgw+5hqz4s2oKOWp
         OlyLwsj/qvaS8PawcjzXMUBFz57EdmZsMXMXdvhhno6Locap20sn/WteXfB33ui2URY4
         NeXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007762; x=1796612562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=stDU7eVKAsenV7XqK3EQJsuIqaGE5g2JAPMGU3tkRMQ=;
        b=BeGbeG670/FfZ+dm4G6LVrmMj6fchR7c9Xo6N6ceNV5dOD8KzqZhx0XXn/4izr6i7T
         4wVMybqyrX97TaRt92+myXjddM1HoxFJczl+mxi6LY2RsqnA6QwnCMmFeU7RLypDUDrL
         5qq+U+uOY97E5TMtNoGzeqr4ZVz6dZpwZw3RTrpGHXociJLZEPzelZ1d4pufZJzviMPQ
         Z3H7ynXMqNNBzodlfzlPlKx+zNVeAK7ySfU1HH+wS08lOV6mADQExx2Hu0SdzQ/wOlOW
         Es7GHnuL5mRhTEDwqO+ar/3EZZTGwWQ3JrzSFxA0N8inqMFK2lFILHMIIV4imLo0Ofxe
         CJuw==
X-Gm-Message-State: APuU4Z+kCND7YkzahMiB8M72uIUqNlIwaTyitcWst9uoU/KHovzgiCbG
	W7xBrbZ9WVlN5un76PVmG12Q3QkRWFygtSPW4kUnV2Bh2Pf0Fii56w5NdqoiTid+h3fflEZ1qAl
	Re6oLkQ==
X-Gm-Gg: AZFdTZfhFLipBwZWOB4ymso9DvvHG8t3u4XenUI/Rf5HwefHr2EF7jvWTdICywVRrMT
	q8z4kaX0AsOyH0JFtNZIBGAXbedexLXJbGlkCpWWRp2dx4gbDLDBconUjYIIASVvyOUrzmjr8gP
	jVEqV/4g+SqigAcMz4w0E4cSsgQQ2SWndkq0+Od5EYsy8MWp9lsQnCtOMRENo7xyJBQDcbACv4e
	mOtBWTbLe5URRCBrD+e8vExbHLZz37RL4rPlk202TuOa2DVNhy5lKstGI0hTDYP3QxriWyNF2hl
	UL4v+q4+6axNEIsHD0ZUarH9m5KVUJSxW9cYI73s2SK0KhYKq0AFFTkTIEFHYHLhXl8s46oiztZ
	m/bMuXCtU69ZCy7120CWRnX4TqCCrtX8bKqhyQzCbaV6I5ZP9EEDCP8B9/S4dzje77INcFulEjg
	4SJFpk0TypEUGcOtn/jp8g4puiu1qkse+XC07Y84yu6FYwS97aCnxR9JwUUIRaKq3EWfPB9KAuU
	YooyfxFr8de1eiDX11vscZ0uKui2tM/FmMXMxK/ubALg+6OmrjSt3Zg6DaCfiXpl08M/8kNJ1Ra
	Xg5X9k+s03RutfzHgEjI6UScjIKa5rhGkNN2bg==
X-Received: by 2002:a05:701b:21cd:b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5567e661emr30336943c88.1.1796007761811;
        Sun, 29 Nov 2026 19:02:41 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([155.94.157.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm82393776c88.13.2026.11.29.19.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:02:41 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	celston@katalix.com,
	jchapman@katalix.com,
	willemdebruijn.kernel@gmail.com,
	joe@dama.to,
	kuniyu@google.com,
	leitao@debian.org,
	jiayuan.chen@linux.dev,
	lirongqing@baidu.com,
	n0ps1edzz@gmail.com,
	vega@nebusec.ai,
	caoruide123@gmail.com,
	weir@nebusec.ai
Subject: [PATCH net 2/3] ipv6: udp: revalidate flowlabel after ancillary data
Date: Mon, 30 Nov 2026 11:02:21 +0800
Message-ID: <9aaca54ab8555a48300d2847a02520694fd4bcbc.1795693858.git.caoruide123@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795693858.git.caoruide123@gmail.com>
References: <cover.1795693858.git.caoruide123@gmail.com>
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

From: Ruide Cao <caoruide123@gmail.com>

udpv6_sendmsg() looks up the flowlabel named by sin6_flowinfo before
parsing ancillary data. An IPV6_FLOWINFO cmsg can then replace
fl6->flowlabel, but the ownership lookup after ip6_datagram_send_ctl()
is skipped when a flowlabel reference is already held. An unprivileged
UDP socket can therefore name a label it owns in sin6_flowinfo,
override it with another socket's exclusive label in the cmsg, and
transmit the exclusive label, while fl6_merge_options() still uses the
options of the stale label.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission. A cmsg
that keeps the same label, or a connected socket's default label
overridden by an owned label, behaves as before.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---
 net/ipv6/udp.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index a6886a0432f9..f23e7ed2a47b 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -1631,6 +1631,11 @@ int udpv6_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6->flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6->flowlabel&IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);
 			if (IS_ERR(flowlabel))
-- 
2.47.3


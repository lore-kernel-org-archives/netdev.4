Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633377;
	b=0D+nZZUc7M5QvX75jrtVqyqvfYL8Iq4hAHARcmymaK1tDlfUGPPRJvvZoIkScqYEuAzE
	 6K+DilHqm/7Tlj7euLqlc88Mlx+DN/e+URfnooMeCALrFiB4Jhei8GhoW6DGQbUTmwLbT
	 WSpKL8R3ZSbA+8EQrCGiWw7ofaYjCbw/ZhnhwaGiw62k5TvADDzqQNrun7OrkF76fyUPQ
	 qG5+aSonXXWTp51BDUeul0mX3Up/yJvD4lQfIyJKXxOCHYKSwehBx52KDjzsOlugP/Rh/
	 giEEd5S5V5fulsQVt+lHh1bXf6yl5FWEjH/HHaF59oSwdpSTesBwhzuXLU/3MpLwodA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P8x7/WTe0nXGsdfPXSneCCvelZd4WIP6wn4PVx7o1Wg=;
	b=zI+gTIXAlKgUze+6/eI8NqnPX+xJsFqCH5T0OcNdim5UsOGpds6NX24G4Aw8D6qcKonN
	 3V3A4szwWX6Sr0c2Bab7/klsqyklMIHsrwHO616Tvz+nzQnuiL73PZ5DvQh4bpz55jow8
	 kOvubl9fSZ2Al5MCOI8bHYpxRvrcm/51djJb76/T3wSJf/EXeioLPIoR8lb+r2+aVWA+p
	 amzqkpmnOa6wQ15jcyDTS+kTvHObkKI3HpD0by0FkagoD77VJXansUnEBcjYY96maL9TB
	 YFZ795noNz6wIXu0u6x5ZJ3HO0cvef2zg1fsM4i2UGuXQ9kYpqrhYuXCa1/UPkPAYJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OGArY/CQ";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB456606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB456606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGArY/CQ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so12194200eec.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798633376; x=1799238176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P8x7/WTe0nXGsdfPXSneCCvelZd4WIP6wn4PVx7o1Wg=;
        b=OGArY/CQnYQyJtGVfRJzAvF6bKXr/rIlyWwz+u9EbbwnvgqYGBZLmXxaBhJG5haVnD
         Pi0wRedIh0rnue8gMZixWWE1Ls/iaupqxs+1Rg25nl5BNCudnDtSENwwuYt6QFenN+W7
         KQ694gKQeTTcCAnyPTGs7wZnLoVFR47hLldHJI84H3i9lfeuldVIcdYEijjT5wRTth30
         TkmNr11dxp84pOd+k9S+YNFMnNpSokGwBgem1eroLeDNrSDsL3HoM/GMfCvqNtCA2vwU
         pTvB5z19VVag0lSQ/dRcIPvsBe0Yr9x1Hgd5qQ8z0qaLo7kc9naCjZ4fSznfOHn85gi9
         ZcFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633376; x=1799238176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P8x7/WTe0nXGsdfPXSneCCvelZd4WIP6wn4PVx7o1Wg=;
        b=LroffrA9q9wo68DqmQea7SeCsnovyth5Vl6xdF58h7A0MGjMf7NoW/INfYtIAAj5Vl
         9vJ1cpfa4nZlfUIpyjk+LwvCM6k+3hMSnPv1GGwFLrDenU8hah4qGHznUXrEoXOvUCb6
         KVDM6O32jtG5I3+FWB3Pd35r6yyVTkPMKbQqueVpwYJBkVPX0uoyCy54k0KC2uEObQq5
         q9l3BceFFhcfz6ezgzgc4HXpjUU710JNCveBXMCKpzzVdc4v86xTOTn5zomJFR4bzWU2
         h111NPhAn3LmX78xd5/j8OkKgVKZ+i+TfWS8YWHkdX6SQBOZVUQf85gbz3s5dmsSpa33
         aCfQ==
X-Forwarded-Encrypted: i=1; AL+hErFsCC5uw+eMRJxRuLgH8TMlf0IWkO2/drh30BHUYGsbYeQ9i0uj9p3qaejbEjTHGJDrPaWWkLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGLlBsrQy7HIKy2Eeqz597WnQUweHbNLr07hvtuuDKJTAsrVxm
	CZeFV2u0Ti4aZep+bK78I92U4RpfizaUctAU0Sring64Har033NmtwbM
X-Gm-Gg: AZFdTZet6WIj+go5E12X8ehFaRc2bH7Kovr/2DH7h7ziVd9PS5tA6ovwukYqAfQg8o8
	lAs9bm6rPaqUQ3QI5CaodX3QOVX64YdZdH/m+mEVOGoChV8A57g1ALMelrVJj55xNMWIHAK0puC
	l0fpdH5gLZtGqbhOmSNwBtMbxwLcNOeJ527hPs1ciJgbgFF1mdKowVNGJ5XjdTo9nFM7ZzWLeq2
	K7GV+LgSh1mZQ9o3n1qDBOlGocrgkac5rDwSRUUFn6zBZ5osjQUflKDGh3Dblsn9uVAkYQjzVD9
	gQrkl3jdnhdsnTTZ2dPUaxlBPBskJYBS5Zh3jNvkx0l7QBD4BIg7yXrrEyz8yGaNfMVKeYtN6rE
	6x6U2GliAi38HMmfoAT2z2MDNh/7sY0XQd8FcVztjxaTu5Bbpz3d1Je0241vq1BabmhyAQEQI+v
	jH+aB7ama4SE/nAE3jMgUYQl9ii9dxsBRdYEZWPsFmh9zf32lvNvFLnsvZ0OpUnlPV5Z6XiUlUw
	aat2DIMy+NCFLSCVA6KiEyiM0Sime2UwiriD3EW7daU59+hNwr2XOwmF3h3YkPYvls8zk/NJzY+
	OJlIC6Ud9V2ok7JrN9EUDC66fbh3EDtEwtJ3IFkN2umvuxvb+yzkTiIv53VLVsPHvc4GMMWHLHv
	wLAwD
X-Received: by 2002:a05:7300:2149:b0:38a:d71f:103f with SMTP id 5a478bee46e88-38b181ea93dmr43115698eec.4.1798633375892;
        Wed, 30 Dec 2026 04:22:55 -0800 (PST)
Received: from localhost.localdomain ([155.69.193.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm69836744eec.11.2026.12.30.04.22.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 04:22:55 -0800 (PST)
From: "Yaoqi Guo (NTU Singapore)" <ianwalls0903@gmail.com>
To: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] ipv4: reject a transport header that does not fit the first fragment
Date: Wed, 30 Dec 2026 20:22:51 +0800
Message-ID: <20261230122251.30772-1-ianwalls0903@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If the first fragment has no room for the whole transport header, copy
in __ip_append_data() becomes negative:

  copy = datalen - transhdrlen - fraggap - pagedlen;

Nothing is copied for this fragment, but the negative value is added to
offset, so the following fragments are filled from before the start of
the data.

The IPv4 minimum MTU of 68 leaves at least 8 bytes after the largest IP
header. This is enough for UDP, ping sockets and most ICMP messages, but
the header of an ICMP timestamp reply is 20 bytes. If the request has 40
bytes of IP options and the MTU of the route back is below 80, the reply
is sent with a wrong checksum, and with bytes of the request's own
headers in place of some timestamps. With an MTU of 68 this starts at 32
bytes of options.

The impact is small. Such MTUs are rare and have to be configured, since
the smallest path MTU learned from ICMP is 552 by default. Nothing
crashes, and only bytes of the request itself were seen in the replies.

__ip6_append_data() returns -EINVAL if copy is negative. Do the same for
IPv4, also before the skb is allocated. No timestamp reply is sent then,
and the failure is counted in the ICMP OutErrors.

No working case has a negative copy since commit eca856950f7c ("ipv4:
account for fraggap on the paged allocation path"). Before that commit,
copy was also negative on the paged path when fraggap was not zero, so
trees without it need it first.

The bug was found by test programs written by an AI model, which
triggered it on an unmodified kernel. The fix and this description were
written with an AI assistant. Tested in a virtual machine on x86-64 with
KASAN and lockdep: a reproducer gets a wrong reply without the patch and
no reply with it, and replies that fit are still correct. The udpgso,
udpgro, msg_zerocopy, ip_defrag, cork_fragsize, cmsg, l2tp, xfrm_policy,
pmtu and fcnal (IPv4 ping and UDP) selftests have the same results on
both kernels. Some pmtu and ping cases fail in this setup, the same ones
with and without the patch.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Yaoqi Guo (NTU Singapore) <ianwalls0903@gmail.com>
Assisted-by: Claude:claude-opus-5-6
---
A reproducer is available on request.

 net/ipv4/ip_output.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index cc192ced800a..765b871bfd8b 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -1143,6 +1143,12 @@ static int __ip_append_data(struct sock *sk,
 
 			alloclen += alloc_extra;
 
+			copy = datalen - transhdrlen - fraggap - pagedlen;
+			if (copy < 0) {
+				err = -EINVAL;
+				goto error;
+			}
+
 			if (transhdrlen) {
 				skb = sock_alloc_send_skb(sk, alloclen,
 						(flags & MSG_DONTWAIT), &err);
@@ -1189,7 +1195,6 @@ static int __ip_append_data(struct sock *sk,
 				pskb_trim_unique(skb_prev, maxfraglen);
 			}
 
-			copy = datalen - transhdrlen - fraggap - pagedlen;
 			if (copy > 0 &&
 			    INDIRECT_CALL_1(getfrag, ip_generic_getfrag,
 					    from, data + transhdrlen, offset,

base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
-- 
2.53.0


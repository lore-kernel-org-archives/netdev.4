Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218097;
	b=RTh7u2BbhJUVwW0eGwqUeKgsshyo+10A5fzfO96lIfvjr74W0b4jgzszVTCw/UwXzFAU
	 xoBM99TaZNO5a5NhMTYP3sYaxTkzW0Vl6aOk6XECLXVp1t2CpvVmfuIe3r6RLS6F4YzC1
	 eYZxK9InDAB1lHJ4bwqJppQtidtv/TUxDgvJNifOpEnJ8RwNHoceOLHhGnZ4dkV4n+Yed
	 fs7KvSh+ZpaPTmXqh7A+0fsRnLjlIemfi4iujmX/FKTGwC3+r4E+mgeoO+G0pDhv41xvM
	 NjS8/1kreX/LW61S+ynkOYBWGCRH0o+pq+C6OVDuR1B6sUY/VdrqwG6pypiYhJbtb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
	b=Nb8rCTJg+K6HaxCcbzuOUnaYOmZELRsE1+5i+ab3dffd9q/Qq7n3MNGCV0MCm6TYGdjP
	 qO10RmHzCQFYtLnF1/dzqHErRTTimPrO8oQu215tnd/5ifhmB2TtM1GOplTXFZ+8q2Ivj
	 /7hVSFlI1owbh/FYG6BTraYvbwZ4mj18Ck9j0b9fIJR90O/bPJbloFNd+4do/b/VN5uHO
	 dE06jBX23EBiVh71IYTuC7+5Vp77zi8WD97X6fIFBJV8D+8ZqtGCxCDozz7G+UnZzA6/q
	 JGvrC9OEYHtOYPsE2MvnP/P3Um2D2FskBAwSULMZ/2zgPPRJIgpp20BVyGsWUvbEuaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XUFjAsRq;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE30606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 17:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XUFjAsRq
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921cf98f9e4so23590266d6.3
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 09:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1798218095; x=1798822895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
        b=XUFjAsRqKcP+umMB9Rahh/8NUhppANq1XcUV6raZ+YlCOtwjdGaUugH74xpW73rFnV
         GoPuaiX0dPK+HwtLTuSNSOG0WdImwI6bBiWlx+X8HEFwgwwitCMUl2c9q0ZMRIBMyvHt
         udUcP8lHqTqf1oc63tC0eoL6A/O32Ml3EncFZNZJYMxXq0tefxKrePZoBtObrL3NRjrx
         x6rNTNvLiLYflQ2ppcSNj7MFpOkcigxk4iEJl/7wTPFDSOFVW9gDx1YeV8penJoH/ylO
         3oQW0QWasQAph6YUYrw+HUcgOmIXYEoSnTeavpbKTTTgfRBbyZuquPdlMH3UptgZp20E
         ZKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218095; x=1798822895;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
        b=xzkP7oYZd57Vco+/ybUsDjgWWg0Gr1lF2I7SX8cPJ6yO8MnWtAc39gpQ97LZLyt4O8
         KUESl+xZSgC1PS8JJ3lm86Mv5YrO4x5iy4viIEPvPspHp1C60iIRm0552aKDlK+7I6YB
         uGYk9lsT/9wNObs0V9XyVE/PepD8Hn3cipB4EsK8ZFQtqmpPPI0YKvQ9W/R8pgRlvgcm
         qgX9Yj5tGovXnmZmKIYSt+l5+Nyg7yBXlFV3p1TEXb8VH55rPS2b80tc/vWX4jOBykEM
         E5S7ei/OQRMLavD0OW2G0/0t8siBQCGMM51Z5lQGOOHGkR5pRoTM0nZubh5qhPkStDC5
         uqSQ==
X-Forwarded-Encrypted: i=1; AL+hErG+A0O69KA9gKUWKnLsAeUDxT6FoECNk56BZDmNfQb5SZA9WL7MF7uH5HmZVas75tTmhEJcyAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAZGNyudP5GWK9Rcwo5XPI/omgIqo2dvIWorL4g/16oUgqvOq/
	RjZ3tZmFhLssjhNtjxJSje4WJNmQhRpj9iBsGhGTNr/RQTAGIvUP+MznzivX94aDChU=
X-Gm-Gg: AZFdTZcqw4BgNT7lUCvlpztagWzruiSPnJE5WxZokeV4Ud6rAHiKQoOON6tAADCwW79
	7n21bFzTznurUEWBOZN8iMzV2oMgVGsZSPT4k6Eir+GDyL3Jkaxq1KViB7R8i6rQ1RILtC1N3Tl
	D4bs0pXiCevybgp3mOVd3afpV/dQnCuL4CX1ln/KO+jdRB56fSmVwc89R7wwyuXDUNkQQaVvAW1
	tUuf34jWNaBZprg8YwGUq/G9AkerAVUShipug6C7ES8I1BHAHfGpoi/f7nbcoZa7AhVZbu+rUl9
	q9fUNHcZSsLu2gFLUDOMz/rYL6Acoeris3XULyBOmJTiRbyHBGIN1OqiAzwxj2xSeSdTgEm1I35
	PyzZrf5d39WIJHRutivy1Culk8ifj+NVUMyUayXo6PbEOfX14C/+1HZvdcOF7p9LzQQp6IpTVzi
	Bx/EmbJDFPzl1+HAExKNHIgaYK5ZiLUymEM/R72aYNELccRLoAwqgWG4+EMl+A7lbvPy5rfjKYA
	mh+hUK6gSRGSkcqpUeGFj2D3tXUqpKfRteUls0982seiBgTe17q9UD//GzoHCnBE9WqvoDveS61
	0om8IzD++QBwk0uD77GViC43blAZ7qVl9C0TISo0faQlTn3d34uDVWKSmD4m7cJwtf6Y4CrpBrz
	8X5z9MhYn9cHojChRaYlST9rVAME3z7GAiEVcNlIAJU5E
X-Received: by 2002:a05:6214:2b8b:b0:924:6ef2:3358 with SMTP id 6a1803df08f44-9249fe87ce7mr215311856d6.52.1798218095305;
        Fri, 25 Dec 2026 09:01:35 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm157105446d6.9.2026.12.25.09.01.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:01:35 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] vhost: reject NEXT on indirect descriptors
Date: Fri, 25 Dec 2026 12:01:33 -0500
Message-ID: <20261225170133.6282-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

vhost_get_vq_desc_n() follows NEXT on an indirect descriptor, so a guest
can chain up to vq->num indirect tables with a large len, and
get_indirect() translates each whole table.  Fail the chain if a
descriptor has both INDIRECT and NEXT.  vhost used to accept such chains.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
suggested, since v1's entry count could be bypassed.

Tested on mainline a3e4404bbb72 (arm64 QEMU, KASAN, preempt=none): a
32768-descriptor INDIRECT|NEXT chain completed before and failed after.

A reproducer is available on request.

v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com

 drivers/vhost/vhost.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index a00151932e4e..bf2f0e8e155f 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 			return -EFAULT;
 		}
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
+			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
+				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
+				return -EINVAL;
+			}
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
 					   log, log_num, &desc);
-- 
2.53.0


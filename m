Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230212;
	b=ekCB73IPA0Jievu+WafV5d0P0WsJ2aC7KidkRje16nKjECD71qCKWEtWsuIryxJsSMxa
	 +/TGgj2OXFzxMroYSdJMKVbgeWpijGtB/+8fFqcK9bm+uuDBYQoyzNM++TUBlpErSLrTZ
	 YsyAyAOB/Mh0UnYNLFjUSCY860pEjW6SOL15k2ujOZbIQKR0yUKvfOPHwllgFpfYk2j4G
	 SRlC6rTqTEi0OxYjwshy6El00gxg6QXGK6pyxwswpogrP1E+bR0N8vGYMmxq1m5r2tEUR
	 o6khJ7hXeQjuPAUIHKSCQ7/Kbm3rcrHGwMY9Y2NJCQ+H66M2vlTSfbqZihXWCvunb4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SQKLWMnWOGX8js5IQjQaVGlCmLu2T4gA+wrYJWN70dw=;
	b=20y/wJoG85up2SqC28wtkailfKIH7ar97zx4G/Sgpplyg2t18xI4Nl6twXvDBhN3tv4+
	 pq1bPiFKq95zMBgNvdmCYN/e9POz1F+eUeUiQ9iNTZiQPCOJUBMSdhQPgNJWBamFB+ekP
	 dHu73My6RprtZj5c3H2gftznrn1xJKRaoG1FMXOYhgebLJPveSlHWp/ODTAQGrMKsABXK
	 r0C8dYehMNT1Jo7BEHqb2RDrNGKPbhzy5u2NYukHU/YOWiKn6aWbCPPQEKYtJRgBMl4fS
	 XBh4U3Z3pypXgNhGDm5Ra5X640nL6r3VLYUYEnjqMHENcUbSXIt2Wl6e/kxDxAZfCkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lpMSQaQE;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843B3606A69E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 843B3606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lpMSQaQE
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92182125ec0so75993356d6.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 08:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230211; x=1796835011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQKLWMnWOGX8js5IQjQaVGlCmLu2T4gA+wrYJWN70dw=;
        b=lpMSQaQECMpf6KmpEZ0dTwKFqfW0qG7wJK5pjnYClz3MvEUWqF2x2L7eR9D/9FG6Ld
         XfL1oqbiywEb7DCby2oASBsmQb9gjy0dsg8sNooKeDK/PT11HWdlTxN6KaveG50F2oHl
         T1328AwepXy3g3zbUUMUJXdyqC/Ot8R7ktICEnF0qnX5v51irpW9+wNBJZQfz0EUpY8f
         sTUKX2XawnE3/Nmz6w4hMiMdz4HltVGjMAeKT3fiN85Q4Eu8ZcAdhBlksRxvGNVOK8xk
         YAwuHp5jPHzDVKA2ebVaU1FLyj/MXjZ+w2uNH9ulMvkm1oeYXeuQcKNlGYd4bsRjww0g
         NbgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230211; x=1796835011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQKLWMnWOGX8js5IQjQaVGlCmLu2T4gA+wrYJWN70dw=;
        b=zi7xhaf5IUfs3k+y2gHn3w0Whs0CUvg++QH5EG+Wm6hcEuhVaoi5Jx7rXcQUBR37kq
         Vuae10P+Y+ZebPRZxS2tI3RkISH9xxImSBKWgrCmW3AfdqCFIdgIfrpODjggaVW3OvgE
         QAsIuQ/nXVGPy4JFEYfTMWj17h5Vq//9EreHLiEDYV8WZcKI+s7Ea037Cs6OyMoa3aV5
         PWVwxIJt0De2EkLKKcoeDVkBOLg3PJE7xJLlttgthXbe2kt74Vi5sn9nedcr0Fp95AMV
         +dmSyrQURyDIC+JpPzDmhPPd3Ha25fGh/i4reyMfhgQu7m4kyDAOc8GoHPLJ1uIcbVZa
         quCw==
X-Forwarded-Encrypted: i=1; AL+hErEIZI8teebp7yDmeEEiu57ssniZxXGWvwinX61ItbcnXbEIkL0Zxy+iP8sts146D3KzDO/HUvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FJlKp5Kt8D6mmimla6wjnbaofNELlnsqtvtm6DekG9xsSrj/7
	WBp/xPWYWznlwOOBkVSPwZQKjOV7oeT9bpeDPlqACsyJhAQdhWe9cnW0dC0gBvooZcE=
X-Gm-Gg: AZFdTZczDhKJ3qF/hpa0MUbeNHFqdWGaAogyU1mwek6PNMQtHiioYynGeBSrRINk5U0
	tWUTWZK6PGeYFiB0SYdeRQEgZEcJXDwcbPAv+83i2iC+usV0FZLbINPrK5Mw/FIGoK0lalyHvg+
	qWJ4Rb3lH/vLhDs8ZnnW+Vx+CdpwQJ6Klbra7qPLjoIq0Vk4VkNhaTtya9YeQBksWlzcodT0gvB
	+lX3wltfD8r6SxoySwOJjopgWGc0pQSvchsuGatlrtl58kNo3pYXNUcQRiRyXu4KuzRMmyfsF9Q
	ZOnNPcqWnuL0arAJQcrMeVKEGpfYe6MedPB92mJXwX9fB+OyW+Eum4OuzwmZ3Gsf9HIMo9zEcuG
	ZxPRiEvRUk9m+BQlDKvm/U0Unz694g3YK5fqWlSAE55riGgBFptBMLfsuGSARX8cCYAaRjwrIb4
	DRANhrdlSYgtNr1bxaJYp2yDZ6ljDQ2FRPL2SF02Ccc+P23MdsTJe0isffU1qFf3Jk8fXF7T1BL
	adxqet7XbhQLdzshej+XgD8d85kJNahRpwJHP8L0QaJJJGy3on1t07FA6JoAF4/bfnlVcXS76yj
	qKOGiqDRZ49IXxOMLoaiswqzfrXYRUwIdt/go4Mmi+2vSoC5DMY1gCcw2ds7sjNz3AogBey60Zt
	pmdOBEOZTo7l+Hpbs4Y5oig==
X-Received: by 2002:a05:6214:5091:b0:921:69ec:ebb1 with SMTP id 6a1803df08f44-92169ecec22mr563543226d6.12.1796230211639;
        Wed, 02 Dec 2026 08:50:11 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d14d1sm356327076d6.18.2026.12.02.08.50.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:50:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] sctp: validate the Unrecognized Chunk cause length
Date: Wed,  2 Dec 2026 11:50:10 -0500
Message-ID: <20261202165010.50048-1-bugs@stellman-greene.com>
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

sctp_cmd_process_operr() reads the chunk type inside an Unrecognized
Chunk cause without checking the cause length. A 4-byte cause passes
sctp_walk_errors(), so the type byte is read from past the cause. In
the case run, it comes from an ASCONF chunk bundled after the 8-byte
ERROR chunk, and asconf_capable is cleared.

Check that the cause holds a chunk header before reading its type. A
short cause no longer disables ASCONF.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested only on net-next 19c484e12ed2 in arm64 QEMU with KASAN, with a
debug print added and an injected ERROR chunk: asconf_capable changed
from 1 to 0 without the fix and stayed 1 with it.
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5; the fix was drafted with OpenAI GPT-6 (Codex).
A reproducer is available on request.

 net/sctp/sm_sideeffect.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/sctp/sm_sideeffect.c b/net/sctp/sm_sideeffect.c
index 35f540fb15fc..e9c77577dc0c 100644
--- a/net/sctp/sm_sideeffect.c
+++ b/net/sctp/sm_sideeffect.c
@@ -997,6 +997,10 @@ static void sctp_cmd_process_operr(struct sctp_cmd_seq *cmds,
 		{
 			struct sctp_chunkhdr *unk_chunk_hdr;
 
+			if (ntohs(err_hdr->length) <
+			    sizeof(*err_hdr) + sizeof(*unk_chunk_hdr))
+				break;
+
 			unk_chunk_hdr = (struct sctp_chunkhdr *)(err_hdr + 1);
 			switch (unk_chunk_hdr->type) {
 			/* ADDIP 4.1 A9) If the peer responds to an ASCONF with
-- 
2.53.0


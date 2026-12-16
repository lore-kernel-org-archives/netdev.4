Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429124;
	b=0WB/1DKFN64ykA/cTjIB5l4SajS13LkPwC4E46NCQWenJV2Ggfv+2+sXfizgU+P94yV0
	 LGHkdYETO5XmYzMOo27qG+zl9+9AdiHutNOAOF4uVbUtiW3hLY3y48t+4EaTmwQmNAFjO
	 ecKXHyrOxPxRQhsMHxY5MQd46SN5cTiOKPufFGgtVIW2L1ISRxWDbfK9eiMVLa2fgjfQv
	 Th31YQ4BUnZNS4QRGVZ0IGMlrehWId9Ozd94ZtJIVrHKvnEjUUxx9lcLu+ICPjBPmaWAu
	 nemXIflSOlMuP55NwnNSSuUW4GsWgO4PADn2ENjDHhoEVL8s47T0R1shG9uVu1sz3WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TNVGjkgWrtuGPQVIvTbdbU2JoiNK4UC4A7Rkpdk4fp8=;
	b=Kh004FsKuLlQzoShy/PFTOokF8YiRIh5l3eqVLe6T+nVLoecNIap4Woue+GTl4ixqG3I
	 aHolvFhLDVUZr8Bh0Ee9sI1mUqTXqjxohfmAblT8ZIlnDx37+ddgupYeYJ6vam7a0Hcs8
	 QeI5+DkT6doinHEkrOOxzF5/DeuUwMcvUS4OL3m/MZZhOtPhp1qOSlJhcqYhmuHS2yPOz
	 iK/PCndQLqx+XpkDCbliGbTc5SxapWIDByzzofds7XpZYyJMpU/bdPFBqVJgsat1/ekfF
	 3DzOkSbOKdC0wB1ZajAvEtRf1WVkaV9OMt2HpjZEmwWqFMFpm8xj4mHk74cuLYQepIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+lzX1R7;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80442606A326
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80442606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+lzX1R7
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-19305bcb6d5so110241c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429123; x=1798033923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TNVGjkgWrtuGPQVIvTbdbU2JoiNK4UC4A7Rkpdk4fp8=;
        b=T+lzX1R7zWgkHvhYJP00a+z1MNrUIE9H1Hccu17Od9IxJWdXyCyNhTBP444EjF6AIp
         DHxYI+Xdt0L3c3i7u8ry+nKPecrZa4Ehx5XP67VvcfVA1aFm5MOXdLpg+BM0FTMIUrL+
         OrzCMw/IrrYdZ8NwuUTiqLj2dxQ2klIE/MOICORPvSQ0WZiYD3s8f12gkE+1giaR6S8j
         p+7wcjpPcRNClVM4XGyGaDm/RYn1eQIBf0+cAY50a2P2pLUlCZVt0yyzPwcE2WtmBBvR
         yPuVxV83g9BmxfeSK5x38lH5if5ByFJm9xvwl7ugRgEc0kTm8/8N1mDOEfYdnn6B0q8y
         9/rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429123; x=1798033923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNVGjkgWrtuGPQVIvTbdbU2JoiNK4UC4A7Rkpdk4fp8=;
        b=l59KFunKGXXIH0yxPZitNTIsJdGq1ezDDbDxOWlOvQ6uRfnvRx/9kpznmr7xoIEuBg
         tBhQ7KantLu5BMnTQUM17uM9DYMr4JD9C2c6ZKkoLbobkbPGzZ8G6A0//Zh27KGyqm2s
         tBnuZr/nL9kbXGeXVgbey0Cn40x9xKnh4ef2IXPWe7LVqEs61Es9CkQN57FuoQtdAk4K
         qD3PRpGxnzd3QqMK/MjsaNmHE4FewwnJSYAHRSGYUDf9H/NkRxkpbY7ySZRixjN/FNLP
         xTnPTO787OWvQSL+WwqFYh1PTOXce6O1pkHfA325D0jRsShKj8kgX7SM4yhu64RUT1fA
         lFPw==
X-Gm-Message-State: AB4q+uFVM0IXsv+7CIFuQEGStAU5JlZc+/h7thTDkiY2HTOx2LKpdcSa
	gkHRjTe30WhE+ObL5By30Aym2eb6Qa47Hiv5fmrwSAb0SOTkSclwj2jpb9tQ8los011IHcR6
X-Gm-Gg: AZFdTZdwcnMq5562DpOlV09WzLX0FAO+v6JA4AtImiV1V9Qp5HDRh1+1OXgHZ6d7KVQ
	4WBc9aFnFUfFLO8tryxtDoOhQUI1em3U1Yx7L4KxxuDNZt97yPRBbdvEohadkcv4+6Me1okdqb5
	xAz0czqKxe/ylnmuRGMAhEIpJF2R4aLGo4c4v4DjZW9CLHjul4IKGYQ2c7Kphp/fIrLO9QC4Pvt
	XXbR4jI+5zWrT5SG+6PjB+RmAF5ZO2qba+YfOcF+bQlETzYs9TPKe4fMxXabEgzrnsvkN1hNaYx
	VpAW3rjfe6o6s2AHnmgx6raq16kFKPuCtbtQQwSubC6CeUdh7fzKY1yAWPsTB+6FGqw9mLnzOWi
	kvuAJ+tnw6+BX5o6X4wI+JdwXB3TGeu/J1F6fbWOCrCD+MQz7eMQvuOSE+kDW6nJC8tYKJJsZJE
	xJmwbDgHguLBKQiQdGEUi5xYIWNgKTq2PW57zHk2V4hyRd98wpGELtT9WXtQlz2dDsqFejvlYWP
	7TjZnxznsnbB0QWNBWgD7HmiadQfyvJQLA8bLXHb4HnRleYncxqb1cvBzCIIEsftrmrzQ/h05bo
	RA+apWWvU2/rpzGCEtn9ToX+T7z1dy3nOOvoD8j9QbPVerOkEEQu
X-Received: by 2002:a05:701b:271c:b0:147:a685:9125 with SMTP id a92af1059eb24-1b852638c20mr2625544c88.2.1797429123464;
        Wed, 16 Dec 2026 05:52:03 -0800 (PST)
Received: from DESKTOP-6D59KGG ([179.255.98.72])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm11003712c88.5.2026.12.16.05.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:52:02 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	tipc-discussion@lists.sourceforge.net
Subject: [PATCH net] tipc: reject undersized user message headers
Date: Wed, 16 Dec 2026 21:51:57 +0800
Message-ID: <20261216135157.1709-1-n0ps1edzz@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

tipc_msg_validate() lost the per-message-type minimum header-size check
when link_recv_buf_validate() was folded into it.  It now accepts any
generic header size from MIN_H_SIZE through MAX_H_SIZE even when later
code accesses type-specific words beyond the advertised header.

Restore the old minimum for data messages.  Keep the check restricted to
msg_isdata(), because internal protocol messages reuse the numeric type
values with different header formats.

This prevents NAMED, MCAST, and group messages from reaching later users
with headers too short to contain the fields those users read.

OpenAI Codex reviewed the historical report and helped refresh the patch
on the recorded current base.  The author directed that their DCO sign-off
be added to the resulting change.

The rebased patch passes strict checkpatch and builds in a W=1 kernel.  A
controlled in-kernel test accepts an undersized NAMED message on the exact
base and rejects the same message after applying this patch.  This semantic
test does not reproduce or validate the historical disclosure claim.

Fixes: cf2157f88a5abf1a64b8c51a737a35e918dc67e5 ("tipc: move message validation function to msg.c")
Cc: stable@vger.kernel.org
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/tipc/msg.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/net/tipc/msg.c b/net/tipc/msg.c
index 39dfd33..963f049 100644
--- a/net/tipc/msg.c
+++ b/net/tipc/msg.c
@@ -296,6 +296,30 @@ bool tipc_msg_validate(struct sk_buff **_skb)
 	if (unlikely(msg_version(hdr) != TIPC_VERSION))
 		return false;
 
+	if (msg_isdata(hdr)) {
+		u32 min_hsz;
+
+		switch (msg_type(hdr)) {
+		case TIPC_CONN_MSG:
+			min_hsz = SHORT_H_SIZE;
+			break;
+		case TIPC_MCAST_MSG:
+			min_hsz = MCAST_H_SIZE;
+			break;
+		case TIPC_NAMED_MSG:
+			min_hsz = NAMED_H_SIZE;
+			break;
+		case TIPC_DIRECT_MSG:
+			min_hsz = BASIC_H_SIZE;
+			break;
+		default:
+			min_hsz = MAX_H_SIZE;
+			break;
+		}
+		if (unlikely(hsz < min_hsz))
+			return false;
+	}
+
 	msz = msg_size(hdr);
 	if (unlikely(msz < hsz))
 		return false;

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.56.1.windows.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007768;
	b=Q0LcHdMnOLYKCGmXRaKoeEBzv1PkLe3RjlDwgTgmowAhgKqlB/2mDJH84mPGbL2GcNK3
	 /e5DS3ftuXLGzMcHgJiiLdJnHCZjnvuw9emat6+9Fw/zpakYjDR3Lnk7r3kPAvQjqNu8W
	 mKfKERAMOqBVxQ688G14yeUU7kpzOnGyIEnhuTfaoQACgqwcteY/S0a1qVVvXcAgvXFVh
	 RflnY9edOjGVn0XE1AKfnj7PBQ6T1nkYTZ3K/BIoYpCC3wZQvLgyUlJvLi5ofPQjWoVov
	 s2v8kJ5tRybAmkxr3YW0ie/4Kgm8oja+Q7s6zgtC9yy/4C6nCNzyvKIAozuxcgYNIow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6m795gWrQxaPsFvaB5EM+H71ny0/1k1gITmtn794yhs=;
	b=vPoYTMFddOL5TCufjiVvasInvigQFRz6Yl5d4OBO9jrEVwrvLCmlyyTLOKrOUjMGqP7t
	 Rf4ZxkM5juKhONBAw6RHl0/4CjKLbnXnPOnixtIBLLXDPfn60+jIFuCaWSOF5qUPdBb8H
	 bkDrdRRQP4z8rRbg8nNUziJCf6qaeULIJqkxNb29f8iExVfOOq2i36b60omYBrt3QyX8b
	 oyrurkd+/C2eqfFP9vyLNoBi/9d8lNsFsLkk+JxjEywaoKBla7s8RSZS6otmjpj2oND0Y
	 GHAGeqJOLUfbyrSxYIGAZCw8qt9bEqdNlBxDqOzbYyjXTDcG3rXGXuIeRhW5OgNNbqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=lEr8cICS;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102FC606A333
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 102FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=lEr8cICS
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5adf7eacdso952185c88.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 19:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796007767; x=1796612567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6m795gWrQxaPsFvaB5EM+H71ny0/1k1gITmtn794yhs=;
        b=lEr8cICSEiLY9c1jy6jj4JhX3PgvlTyHkhCCZHls80COjc/vbkpS/1kP4RV1+VDkrI
         0K9YpnNaj/N2rYoQpI7r/xOyhf/jtA8Vzl12ho42gl3eOUtUOpsEQL4jBbSZ6EymUwwW
         Iy5pHxgxzt0PQq+7mthKJ/x06nko8ANMLA9zpJ2pjfHR7TNo+wL06wHcjDqMpa+A9M2D
         I8/CPBtNvM+k0ieKjKWyFCDWD+wGtbsf4wKBA+oHBhbz3N9gmx3GwrUrjKwiVuP1TVpq
         glKkoyVVTFXmYQba8a8PDnQr1fXL41dgRrK94CHRJtEqxCj3JdywPzeMb50Dy1EoHBmW
         cbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007767; x=1796612567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6m795gWrQxaPsFvaB5EM+H71ny0/1k1gITmtn794yhs=;
        b=cPJ4evDwOUkYOZPEyUF/nwF5KyjFH1zYsk5dNbeeYmMdq/J3xTiasWIjJfzKFwLFuH
         MP7djU9RTd8AkMNkNBeLOnLrNfwE3o7D5dMO9KKZKJQMB8ncGNu6QrJud3uwA39Bc1sC
         u3xH4ll20F67l/cDInM8+2RhKU5kT6Ty+Ry3ebJIttpsyxJSP9WuE39wwReYPMrsXRdq
         6etTse3u6BVpCy6SFy2Mjs8ax6cj7Pdql5+N3F2piyPnEqA2Rip3pJ0okM7UEjpRmjS/
         LRQ+zjCWPBStmcyETpX3lpJcYVbXJzDRi/vqZ5kstdIbMa7nDESwJBSGwfnh1LGZcIjC
         3M2A==
X-Gm-Message-State: APuU4Z8a3Q/PNE7RqG/bJp3JRdLSgTJShsygBreFZF9JvYSUR8KKi5Lq
	lyZ1NDVTt/rwL2uGSNPiFAARu23GDok2xtKoXqREPDlnyB5qoA+Mi25OuCo5NnuEtNvS/FST55k
	dN2unUw==
X-Gm-Gg: AZFdTZfmN3v1l/t4wiW2NsGXr/RGJZLTWLNncG38HKEhRBNmh9HH9DFjvYBriRHDjto
	JjYowbayXUWb6MU8dGMt2AZpuR7JqrQjk9ObTdnpiBwSiQ0UXpyNv0ZL4LL7L7soWs41EI4AEx3
	8C83mbbYPuT+RL/FB+yAM8p+7/N2spfYNsOlqY43GN+ETJyCJtc20PnX1/A38fmajNY21bRii3Q
	QzzuYw/ACMjDEndWvg1WpcDwlmsloDPXgciD3FJlXlZycLXSS5mxRM743zLzNlMUOiAZvKtmP5r
	Q2HnOu0syRnTJEPII4WTw3teimd6nMWG1MrEV4glIXhg4uN+6WHoSLu37Q7kFK7pFVzehMMgBO5
	YjXd4FePWWScbSXmv/oq9tSXVE+NK9TfsIxoyToZLyz9fcIcuXIfY0xX8PS0c3lyFax5zdnMDYE
	jJX63jdZZUn8leGLIe6qVu2KCV0cawdZaq/6Dy4Arz28Uf7HxoFFVw9udNjmLpLPqMuVES6e6V6
	2EkDmd7j4DOFAIYv3JVA/Eloe3VSZkcENrhcMY121NWDqzaoXF0NsnNf4V7xvyhRHNGmw8LElPF
	2KUB3uMbkzvlLE+CbiINcULTuVJ2c6JDsj/DFQ==
X-Received: by 2002:a05:7022:4398:b0:1b2:610b:878 with SMTP id a92af1059eb24-1b556877921mr43144770c88.6.1796007767075;
        Sun, 29 Nov 2026 19:02:47 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([155.94.157.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm82393776c88.13.2026.11.29.19.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:02:46 -0800 (PST)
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
Subject: [PATCH net 3/3] ipv6: raw: revalidate flowlabel after ancillary data
Date: Mon, 30 Nov 2026 11:02:22 +0800
Message-ID: <c91c0e8850d0befbd088e68165e52c83b39eb715.1795693858.git.caoruide123@gmail.com>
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

rawv6_sendmsg() looks up the flowlabel named by sin6_flowinfo before
parsing ancillary data. An IPV6_FLOWINFO cmsg can then replace
fl6.flowlabel, but the ownership lookup after ip6_datagram_send_ctl()
is skipped when a flowlabel reference is already held. A raw socket can
therefore name a label it owns in sin6_flowinfo, override it with
another socket's exclusive label in the cmsg, and transmit the
exclusive label, while fl6_merge_options() still uses the options of
the stale label. Creating the raw socket requires CAP_NET_RAW, which an
unprivileged user can obtain in its own user and network namespace.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---
 net/ipv6/raw.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/ipv6/raw.c b/net/ipv6/raw.c
index 00d832c7cdae..095e355ca162 100644
--- a/net/ipv6/raw.c
+++ b/net/ipv6/raw.c
@@ -849,6 +849,11 @@ static int rawv6_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6.flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6.flowlabel&IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6.flowlabel);
 			if (IS_ERR(flowlabel))
-- 
2.47.3


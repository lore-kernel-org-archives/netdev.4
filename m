Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408485;
	b=EB8diSE50HKysncrUc1O7RtHQmrDYw3dwplhML4qpOSuCbQsd9Pz2YqEd8N+tBHZ9gK4
	 RIvDQpzsvieib0IKh+lDbfTdwhVp7qjNUqSUsVB4UBl1fqXC/S3COQKX4UMEhN2lvEsMF
	 SlCgNPXi0vwnMzx1ZggnsubYnzfreTtq5wMJ6I064aQcEmvCpRKOI2QKBgQQdmZJCQgxD
	 VdPXkmaSLXAIXlmsRfMjEaAca5SWPE9NrY92QhskO/XMUQnt9AlCnDOX1vmvkpoeGvfJb
	 HWigoXmrkEJCvKXWIPtwOPZFGnrij0LV/yUqKMYaoMaZEkn+U0FcKBViXpuzWJNKwew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XZQaGrw4njhmLVEL5oDNoWSUeDzRCOO6LsO2nrpWQuc=;
	b=c54x1eH78cGhI9is1NqXC3MS7ZhYbWdgh9KJlK8ZivD6N2TmBe1GnNPp9hmbU4h0wOOn
	 Dg5aiUURMT5uT6BE1AzNY8716X9e794Cugv9ZBqiWUU3jzes8cFWwD0z9mbDqohvCnUjC
	 yD7nC+M4D4xV3dVOlI30oUxwd5vLOk7sHh0KzCPUcbiHqaY0Db7yCXGKXHJx9ElzPGEPk
	 /nHi22hH9JIQ20vWEUoCZs9LDXoYjsP+clcSYHdyRmliGteq/XSn+xtjCmVE/o0UdK7lU
	 9KkeC5Bk9LSvRxtiwpuNV8JxLv/DJZUVsZpXj6TZv0Cfsxh4BSadRuTAgcQAoDdvaOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rqc+m+O8;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1266606A335
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1266606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rqc+m+O8
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1666808eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796408484; x=1797013284; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZQaGrw4njhmLVEL5oDNoWSUeDzRCOO6LsO2nrpWQuc=;
        b=Rqc+m+O8T5zv0E1O3jvafG0fESPBVUwPs+XuxWfH0VU8mdTDBjLFOJyk8OCtN+Btiy
         xtuwKLpFlCGg+Pe84DCjQpZWhk++wULjUW3ei+bzHtJoTjMidIamSqV52hogPU9FnLZ5
         J1iHsLWLaVGnMj1oP2IHwG7M0pUiuQ04LMApiBWG/lngiab6fG+SFsTAfsu/Eq3pYo29
         e3t8Ju4kwb4JSc383QGeokt4/SZCTc1ZAiKKWvmf5TviPJf1BBG7iBb/eUdwfYYKOLQs
         Jf1ujnG6j8UANINQw/Dkyt/RP/bjvxj3aTE+JEc6lz546+7wHjNL7T3sYxZYiTXEUK+D
         c38g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408484; x=1797013284;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZQaGrw4njhmLVEL5oDNoWSUeDzRCOO6LsO2nrpWQuc=;
        b=qUtf/de8HjrQq8xesyHXj3gUbi43FdqjXB/ErIbv93TC9qyAgpbUSTbFfC4PRRe7yP
         kOfw33wko4mqVOGd9KrgxNBtpidSSEFXB3ltWGcsU8u2XTNwRpJGVk0+I2vPlxCc0NIY
         lCW1rKMXOF+I1CKWSD1/KJp6Cly1/fD7ABOLzy4Zh1+olW0XTCoM2A729z1HmG6uWJdn
         rdsbtU/5wygba/4p0p01rwRsABXywxakp5B08P1RKVMY5Rt54A2MCQjTqmnlIU1scdRL
         vkbGg6TEehCLxQ0ih3auQqXEkMK4bZeLbBjYZ7e++DsKYo2n5mQQPEA0lxtfcKWZdU56
         4zlg==
X-Forwarded-Encrypted: i=1; AL+hErHyJcbpL+AUNyFUvnltgo6ZzLSoB5xyG6BiSv7Kxjz5KmT6y/lJnoIdhoSUBi1Sk2NWUEGEONg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXcFtGU8ecvxNmUEJwGvgavhqkuUhse18hNKlp2Za+xlFh3eo6
	SE3+a6FOwxMgb71UtrLFNbWfsA+87affysTxIWw51dmTptfLB4WZtDp2Ev8IgHoertkM8tkVjah
	Qaw==
X-Received: from dydl6.prod.google.com ([2002:a05:7300:7486:b0:342:c2e6:20f7])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:69d9:b0:387:3b28:1b4d
 with SMTP id 5a478bee46e88-387521619f6mr2259407eec.9.1796408483482; Fri, 04
 Dec 2026 10:21:23 -0800 (PST)
Date: Fri,  4 Dec 2026 18:20:33 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204182035.364657-1-elkin@google.com>
Subject: [PATCH net v2 0/2] nfp: fix double-free and UAF in CCM mailbox error paths
From: Elkin Cruz <elkin@google.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>
Cc: Simon Horman <horms@kernel.org>, oss-drivers@corigine.com, netdev@vger.kernel.org, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

This series fixes two skb lifetime bugs in the nfp CCM mailbox error
paths (both introduced in d3e4dfe060cc):

1. A double-free on timeout in __nfp_ccm_mbox_communicate() when an
   in-progress skb completes with a non-zero cb->err, already freed by
   nfp_ccm_mbox_skb_return().
2. A use-after-free in nfp_ccm_mbox_skb_return() where cb->err is read
   after dev_kfree_skb_any(skb).

Changes in v2:
- Add patch 1/2 fixing the pre-existing double-free, flagged by netdev's
  Sashiko.
- Patch 2/2 is unchanged from v1.

v1: https://lore.kernel.org/r/20261125221658.1420387-1-elkin@google.com

Both findings were triaged/fixed and commit descriptions were drafted
with the help of AI, then verified by code inspection and compile-tested
(W=1) against linux-next (not reproduced and not runtime-tested on
hardware).

Thanks,
Elkin

Elkin Cruz (2):
  nfp: fix double-free on timeout in __nfp_ccm_mbox_communicate()
  nfp: fix use-after-free in nfp_ccm_mbox_skb_return()

 drivers/net/ethernet/netronome/nfp/ccm_mbox.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


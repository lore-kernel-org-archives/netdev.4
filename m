Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904592;
	b=CWgs8IYgV8UXWRDASZVDyJ8mXlsmexw2d7ysWtxwqNO4ZeoxD8Gi30gek+EfJ1V9jwHJ
	 LKHGUtIzcY5SpQCPuhXMVIpD3DWYe9obhRjvQiWjGRgyJeHnUuYtctrN/9jqcUBgyKLbJ
	 JmfrkEEzjYZUJ8m5RMWJg2Qr2AU+AFfF0xsIwGzOmuwVN2WtLexiAm2fgg1OQq2gAibmL
	 rtTbAWjSpLamUoL8f5xKtgF/XxYOfk0p5OtlIkvMGtP+JsGAvNeWMv+uFN8Fu2fDdRLJ0
	 1eGy44LcHMOS6Al1e+gBAcx076RmgchWfxNNO3zbFxYiI+PcdsvkN7Eh+iDtFArw9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GE5qzsPeIN8XhptqeJY/MN5CaJPnfr3tG9FbXGVQKN8=;
	b=s+FO4Md5bkgZFwzkrsPQMSU2GyCFHm/IVOuLmppg/96hbNv/XYY/pxklhqyFitwdabKc
	 poFlg663TWVdp8kne/MLN2VEVqEQnIBobK4JzzkpLdy7O6eZWX2CZf8veUb5pPhdbOcnY
	 mioO2/0N2e8qxjQr0MVss2spPZ6J0rS2q9OMnSIgkw59EShpHqzVDFhkDQlX5qiY1ngne
	 t9ZICDVDa4b0OHaLw1Gwjzj6n+jb5i+qx5Zuj6fxcZXWQvfVj10fiDQjbDIJ55qHAzL6C
	 MBhICX0Mhfb7AFCG7+eWatFCb/0Qn9ROfwAdxvk32GOr44JReAnQCvDyxTgkAtK0T1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPISDx9X;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7999A606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7999A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPISDx9X
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso248983eec.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904590; x=1798509390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GE5qzsPeIN8XhptqeJY/MN5CaJPnfr3tG9FbXGVQKN8=;
        b=vPISDx9XW/7l8QrpRZFq6K4V2VE+UJf7/W3qHpaQ2eZO2RDUBKwfuXaxat9TeoIS3q
         cF8HiB219yQHIDK/BrumZRRggZNEr99kUORmrxxrUNvlRm5cMXl3+YONGpvmkImBdBHh
         MHgosmqCbj6x5+2MuOdaQXHB0zCxnGj3gMt8cABgKBPK5d3JAV1vX503I+W0eCSVMCm2
         8M7lAX3HvkbDnoxhn9DHyzNRDaTayRRgPNlFYD9EC22qGhZ764T08YUnt5m6/IVsVdD/
         t6aRaL/XlU47BkOyrgPP0ERY6UjAgo9jxabPZgDa64ZeeHN+rTHqNikcmeYZKruc6OvQ
         4j2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904590; x=1798509390;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GE5qzsPeIN8XhptqeJY/MN5CaJPnfr3tG9FbXGVQKN8=;
        b=D/By2qnkYBRGShaMqQYMXhYNlrGpH6Q4j5728S5Yre8fzAmDj3W2uG03XHdQRgvolk
         /XpYaVF1DUU8fwUCTMaeN6805o7sR24G0oKzB3ojQSnwsAgeAA3/NeP+0sN10+IBN8aC
         27GWXlf9RM7sktetptfe5b9evHduqgiR4A7u7cJTE9GeuqYVPh/gZ8rRhxEuel1/LiVd
         lVrLrNhYSF/Y2LVjCNVVueLCzWplQf1bRvdPTHcefRC0rXZnvt/mrbpGyxtGE7EcmzoC
         RzeBwY7ZQk6tBR32bWiEZL8E5bzmq1rg0KmNeh4HkjbLVw2DBiQlEsfF3Vuo4y+b+loS
         gp/w==
X-Forwarded-Encrypted: i=1; AL+hErHzKvEllDa74F0gAhofIJxhg+hF3jbmG8NmkvTkU96aARiHYBPlNCvHst+gSnuPff2c1U85n+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdTIRZ4fTWsWojQgCR+5iczS1iU+pEqhsz8Ftc9Fodtoq7YDWw
	9H69yEgSUN+/pniDWvwrvIgolksNov5LwJGSTdaq4p3T8fCQP4rOiUBu
X-Gm-Gg: AZFdTZd/kN6rNGNFSKjdGw9raXWGBU6Mbg+6Cu9Jf2TT0F/obCjWEyIX3Si13OlAhfi
	kyQXkQ1JIBpou66PGp1nHA8TnHXp0tMtWNVTTH/mUzwuhl0EvwskcSB+Ivot//YrfBZP0grsI/x
	iT0iHB/ggTr3N5FqSyqMYsVG6dQYNPxNMzRs71qNOaS+lvUBzYfY+6Ys5uHb0SnPFA2NA+wAj6k
	4B3v1QW8m+zKwqv32rcMoNRLc28u7IQn1/tTQTrJuwbEYb1N/sxqP2uwwRv4nwZFqLdD74Rbxb/
	p02xzuNmLHPszlCXl5Lm5diEZD8rZcwtIzuu9T5kolFuVMpSriVx5zhCYUAX8JgZ83kD5BzRu7C
	gETzwF3AthFKj8hn6d9Oqtx26qdw9neNm71zhweAam58ItuxdX0Cpy+lzlSQKpT+Cvw9Z+xIT4S
	EnOYnZ/IlueQHIa8jhDyJVLqyr69hIQn3vOeUwqmMPZLwu18/SauPH2ZEPz6uezQLQPCF/vLSh7
	Fr6iyTRVxbT2Aib0Hz4jiR3rRaK3sXiJkceVs1j1kJuVoiKhj3rCWsPzgL88zA0P2aEg94ozMZo
	kmEofYrfafZwA3dgKIaItZyffFNmsu9CjG86/Cwl0NqDJXYRkhuioJ6uE4C6OnGh4vQPGMC2A/F
	CIo0agwrDTb9qxoa0vsOrKBkx3XWtioIuzBzgvTDjIHRP+pR/qMSCH2JrPI0zv+iwx33h
X-Received: by 2002:a05:7300:1481:b0:38a:42e6:fa9 with SMTP id 5a478bee46e88-38b23e5c3dfmr648036eec.27.1797904590287;
        Mon, 21 Dec 2026 17:56:30 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm30703302eec.9.2026.12.21.17.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:56:29 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 0/3] net: fec: ptp: guard disabled PTP clock with tmreg_lock and preserve reload_period
Date: Tue, 22 Dec 2026 09:56:21 +0800
Message-Id: <20261222015624.1526804-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series replaces fep->ptp_clk_mutex with fep->tmreg_lock, guards the
remaining PTP register accesses when clk_ptp is disabled, disarms
FEC_TCSR before gating clk_ptp, and avoids overwriting an active PEROUT
reload_period when a PPS request fails.

The initial clock-off register access and reload_period issues were
found by source inspection with AI-assisted analysis.  During review,
Wei Fang pointed out the atomic IRQ and hrtimer paths and clarified the
i.MX WoL stop-mode and FEC_TCSR hardware behavior, and Sashiko flagged
the shared-clk_ptp level-IRQ, delayed perout_timer, clock-off PPS
disable, driver-removal PEROUT cleanup, and TCSR readback cases.

Changes in v5:
- Patch 1/3: Document the prior 2022 spinlock conversion (b353b241f1eb)
  and revert (01b825f997ac) in the commit message and carry Wei Fang's
  Reviewed-by; no code changes from v4.
- Patch 2/3:
  * Poll only FEC_T_TMODE_MASK in fec_ptp_disarm_tcsr(), as TIE takes
    effect immediately and only TMODE requires synchronization across
    the 1588 clock domain (per Wei Fang).
  * Add a comment on the !fep->perout_enable cancellation check in
    fec_ptp_pps_perout() (confirmed with Wei Fang).
  * Remove the unnecessary spinlock around the initial pre-publication
    fep->ptp_present = true assignment in fec_ptp_init(), clarify in
    comments and commit message that fep->ptp_present tracks local
    channel/cleanup state (not PHC object lifetime), and keep the
    existing fep->ptp_clock pointer handling.
  * Consolidate teardown into a single-stage fec_ptp_stop_outputs()
    helper (close admission, clear PPS/PEROUT state, disarm FEC_TCSR
    under tmreg_lock, then cancel perout_timer) called both before
    ptp_clock_unregister() in fec_ptp_stop() and on the
    ptp_clock_register() error rollback path in fec_ptp_init(),
    removing the duplicate pre-/post-unregister cleanup stages.
- Patch 3/3: No code changes from v4; carry Wei Fang's Reviewed-by.
- Link to v4: https://lore.kernel.org/all/20261215050030.1809001-1-shunsheng1218@gmail.com/
- Link to v3: https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/
- Link to v2: https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/
- Link to v1: https://lore.kernel.org/all/20261207070110.2593457-1-shunsheng1218@gmail.com/

Notes on scope and testing:
Pre-existing PHC/IRQ/ethtool object-lifetime ordering in
fec_drv_remove() remains out of scope for this series (to be handled
separately, as agreed with Wei Fang).

Build-tested after each commit on x86_64 and arm64 with W=1 and
KCFLAGS="-Werror".  fec_ptp.c was verified in QEMU x86_64 (KASAN +
PROVE_LOCKING) using a simulated MMIO, clock-gating, shared-clk_ptp,
and level-IRQ harness covering PPS/PEROUT clock-off/reopen, WoL
suspend/resume, delayed/immediate PEROUT during fec_ptp_stop()
(rejected with -EOPNOTSUPP), failing ptp_clock_register() rollback with
a concurrent delayed PEROUT callback, and TMODE-only disarm polling;
fec_main.c was compile-tested and reviewed by inspection, and the series
has not been tested on physical i.MX hardware.

Assisted by AI (Claude/Gemini); reviewed by the author.

Yaohan Li (3):
  net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
  net: fec: ptp: guard PTP register accesses when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec.h      |   4 +-
 drivers/net/ethernet/freescale/fec_main.c |  29 ++--
 drivers/net/ethernet/freescale/fec_ptp.c  | 174 +++++++++++++++-------
 3 files changed, 137 insertions(+), 70 deletions(-)


base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.43.0


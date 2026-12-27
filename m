Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343174;
	b=MFr2S4uUZ2q3kEjUfiPY7/mfQbpExqFKnTmAhCgWuSh+UpQvtfI2UnYp6yKdLoi4ApFd
	 u0xmHlmytx7glkYiwSuOAfp+VEjeNdOFyBnJ2VtNk0tWpW9PxOgoVYgzn6tCAml2vY/+V
	 XTrNrIvHFg8F010+io1/LOMlCxIkYcH+59ivFDp4gwlDXb1PsLPTdKvACWgJUnigZvc95
	 7iCvPRg2OV05926tzL/OMw4nwNpoSmiMkgXhCAFyXIo4SAJpgvXtGuLFMGGrBVF2uTkAO
	 xl7yP9ged0EI5XzUf9r5OxVpuMNx5J2OuR6utaPSNOtx1iS8WcfvIC22mJ1jbX0m89w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KthyKmEPgDKPbYNud628EgmuqtEDqZehY2UghianRtM=;
	b=sZ55c0dBZKVSUAZG5Q284OV+QLw+HGLvM0suUl6ZljWGNbyVw8aE8o4YnsMaacztHd+S
	 uXVg7MpVedhFOYp5Pxiec7gKEZ7iXvpTRJy7pVCfMJM6ARlN6x89A9qk18DrzN0Sujui5
	 tBUcqBlcfBnBWk3MsbkVQhXQNk0JpyXCCfo8yCknwp5O8kkvTdrhcquKtk0x9XIJXXDuI
	 SuI6p57+qfZrQeGDx+YhEdLUChOGaLxCVvThO5lzPXY2kQ8h+Up4i/V06tUMF1AtU6fPm
	 NasRtgRNYXhGRVkbdGVtBkzFPtg+XfiNQpLuYXOUzgAFzres66fZaDcSWN51eaICIiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJcUMGfK;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38BE606A324
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38BE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJcUMGfK
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38acbc73b74so4346669eec.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343173; x=1798947973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KthyKmEPgDKPbYNud628EgmuqtEDqZehY2UghianRtM=;
        b=KJcUMGfKXDSy5NrwCucdm1KAZ6JI7LTqRcxWLkgCCn9uWRdXARQVPreGGhXY5jvxcT
         VEpe1447k9IWsslyZO0Nw+XTQK/g/kXRdWdlHimHi4/cApCxPA4G2evR9U4tPbwTmURq
         tETV7z8v+tFL9C2SwtfGyr7/bPtjXkzYct9ieEj9+lRDT41jsqjMW4EktrKvt6UsIxxR
         FsTh3mOsnjtkD9wZBX/ezT/Jbk40NAyCVDpVXr8JHILJh8kp0avuRdkF9WO+DemgqZBa
         YFG6ZFZ97GIQV7WqcrZdv4p0dk62iYRxGstKWWcdc56BMXuM9F59FfRD7TRvKApjorbW
         DXPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343173; x=1798947973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KthyKmEPgDKPbYNud628EgmuqtEDqZehY2UghianRtM=;
        b=RCBUJLzu34BszTAEFvGrYycxJBiobMaYVyuv2hC+Uw1OeaRd3iU+ldbBShpJe6rk42
         bIxycrL3NcBFNob7Rd6EaUDcIjoR19TNhVVk0Xrhk9r2+noNttn9sBr63V61GTcBleWl
         zOn9SnOmJd5j7Tu/BPpFn/iSYiA6fC2Y1I5ukOEr57GCx7mBIp8Qq0CdUb0U1xo+QL5T
         R2bggP2mTfQ8r2UlOx5Q8hD/pOy0fHmGdj0g8b31u4+7JWji2yaNNRp67R2UNfp5Vc05
         JV2qhfpE0vWz7aVQu16InTv++7FNSZEOyaNo5tSkbw5nL9xdkCClb4y3zO0MqjxzqVoi
         vQDQ==
X-Forwarded-Encrypted: i=1; AL+hErFgTJwXJqAHzzcDbUWwgTTN6YoMcGHIDe7+8kI6VfbwR095ARcJe06msB6W8RVgu2ieLDmHtlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzCK5dauDkEVkZUJjLZUyCimwj+/X2Qh2p4O9P0gQDcvKwc/6D
	zphb8svU/kRp8Yca+NDVTEeC/D+H0M+BOAoCfvcSpt0WWvRW8WTgDDAR
X-Gm-Gg: AZFdTZdz4m8V+KrLFIs8fM1PbvPOhQ4gYR0HoFORBlIOCjOCynkhjdRnA9SnT2L+end
	RHo0WlZDDv0DXh1SIzOvnTBQtz8vPKfvOxm3fKFin7LZTSDukFAwN1wqZ0UCc3u4uCO+OXZCcbR
	ceYdMJd5wS6hOmZZVpT0TQsvJ76vg3hXGVces9HufFZjFYZOgh98QuKEyicLvbzHYXEcPdo1fYo
	5rO+CJRDlD4ObQjMFZIM19JO85J0K502QHfwuqq/a5z9Q7tSPoF0UkD9TkRP5ccPQI81l37ZCpT
	tQer8DglrMaH/FpgMvniSvWmZ6WFZW51pv/DfW5TKo4Bd2IB+yfDsv08GhOfPqd4uAT98U10ptv
	j4DhKZG8syEYA8xuKYKP6AoHfPOZkXGYaE2HowBJNbUR/4Wkcgo8A6hUVDMMl3KzkXV6oTs1XSJ
	xpcfPZlcc5cpPK7RjhSRChCW+a61Ge45dbhx08AXm51l3wm64CoQa71Nlux9UNgTRUtANYs36is
	1PUYEwlrTFw8nuAGghVCcWxiqqaU0ih5/Acp2TKOh5m7XVdaC1N1Mj5plVqFQrZgHNptdWPhwVR
	pHLx07YrZo8HWFGHtv2UPC3nEZToOycbTgHvrj81O4HyC7NonVd614Wb3DpON1T87thhJAj0zbT
	pmYVvkA5A9+tuT7I3s9LS0A==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr26814226eec.3.1798343172616;
        Sat, 26 Dec 2026 19:46:12 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm11720626eec.19.2026.12.26.19.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:46:12 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>,
	UNGLinuxDriver@microchip.com,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v2 7/8] net: mscc: ocelot: free the number of a bridge that no port uses
Date: Sat, 26 Dec 2026 19:45:52 -0800
Message-ID: <20261227034553.633508-8-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227034553.633508-1-koralilgun@gmail.com>
References: <20261227034553.633508-1-koralilgun@gmail.com>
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

From: Koral Ilgun <koral.ilgun@adtran.com>

ocelot_bridge_num_put() must free the number of a bridge when no ocelot
port uses the bridge any more. It tests !ocelot_bridge_num_find(), but
ocelot_bridge_num_find() returns -1 for a bridge with no ocelot port and
the number of the bridge otherwise. So:

- When the last ocelot port leaves a bridge, the number of the bridge
  stays set. Once all bits below num_phys_ports are set,
  find_first_zero_bit() in ocelot_bridge_num_get() returns
  num_phys_ports, and each later bridge gets that same number.
- When a port leaves bridge number 0 and another ocelot port stays in
  it, the function clears bit 0, and the next new bridge also gets
  number 0.

The ports under a VLAN-unaware bridge use the pvid
VLAN_N_VID - bridge_num - 1, from ocelot_vlan_unaware_pvid(). Two
VLAN-unaware bridges with the same number share that VID, so the FDB
isolation of the commit in the Fixes tag fails between them. For a
frame in one bridge to an address that the other bridge learned, the
MAC table gives a port of the other bridge as the destination. The
forwarding mask of the ingress port does not include that port, so the
switch does not forward the frame.

Test for a negative number, as ocelot_bridge_num_get() does.

This needs three earlier patches, because each one stops a bridge leave
of a port that did not join the bridge:

- "net: mscc: ocelot: walk all ports of a bridged LAG and pass on
  errors". Without it, only the first ocelot port of a LAG joins the
  bridge when the LAG joins it, but each port leaves the bridge when it
  leaves the LAG.
- "net: mscc: ocelot: skip the lowers of a LAG that do not offload
  it". Without it, an ocelot port after a lower of another driver does
  not join the bridge with the LAG, but leaves the bridge when it leaves
  the LAG.
- "net: mscc: ocelot: leave a LAG only for a port that offloads it".
  Without it, a port in a LAG with a TX type that is not hash leaves the
  bridge when it leaves the LAG.

In each case, ocelot_bridge_num_put() gets a number that
ocelot_bridge_num_get() never gave the port for that bridge, such as 0
or -1. If no ocelot port uses the bridge, this patch then clears that
bit, which another bridge can use, or calls clear_bit(-1).

Discovered by an AI code review agent (Claude Code) reading the source.
The Sashiko review of v5 2/4 of the bridge series "net: bridge:
switchdev: fix the hwdom state of a port that stops the offload" also
reported the test and the call of clear_bit(-1). Not triggered and not
reproduced. Compiled only (x86_64, W=1, sparse); no ocelot hardware.
Claude Code wrote the change and this changelog under my direction; I
reviewed both.

Fixes: 54c319846086 ("net: mscc: ocelot: enforce FDB isolation when VLAN-unaware")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 10f6956ee6f2..e14c8f810cba 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1370,7 +1370,7 @@ static void ocelot_bridge_num_put(struct ocelot *ocelot,
 	/* Check if the bridge is still in use, otherwise it is time
 	 * to clean it up so we can reuse this bridge_num later.
 	 */
-	if (!ocelot_bridge_num_find(ocelot, bridge_dev))
+	if (ocelot_bridge_num_find(ocelot, bridge_dev) < 0)
 		clear_bit(bridge_num, &ocelot->bridges);
 }
 
-- 
2.43.0


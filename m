Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548184;
	b=C+xVeGTLTWL2ge6IpQWcQXKWjGYD8jPl+byG4peTGj/EIOozKG2Vxp6Zj3T21bcVQhpp
	 nS80QL45KriHm9XWRG7NtoBSZcWVIXyFVYQjkbGr47ZngSaPrNiKWvx1BWrk3JsBm3ISp
	 mY08a7Ng6+Nuvmpqu0A7qfOPhGiktH779vDjZkMv1XyXbwzSWN+2tKBTF0xnLWESothXf
	 g3FRicuCVH4KS693DrzMVE1y9EXZ78c2xXEtSxUFLpcDKhAZYGRC25tlS033mIXPr5DrA
	 4zS1k9oL+jK2qXO1nuev0OxYaOsnOAows0f63pl0M43j9Im6pr4weJum4n1FIkfslVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CqAvHaXCVsQHjtgOSFayrbpHJiEQ+1k6m2VvKBwonQE=;
	b=MOsVIj4cv+PdgzzXFljdsFYP/1Lf8kfNlQE2KQG3VRUJBZXbzD7ONOmtQ28asF9+wXpK
	 krQK22BKsKn0WquPI0Tyh0DZoc7C32N2qgMGQqgdgBD9Xm5RaEI0omeX35LvPWsiCjtg9
	 LmOmoWm2m/5oluJbU+OcxmuhycJrVJw76HQHSWCfMWCmmegLd8LUorirI5oGps2BuvbOU
	 aKriomzogWcNgtjR5itUS4zAfTUyd4EsGyioErK/jiNdLogLjwhoDatXzbPU+l1eQJTlu
	 zkxH9WkNOfw4LLaPgom9Td9AFC2IvMcNcJfzge+3jJ25cPXuSyzfLIOzhIVwnwse1tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wmtA+DLO;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40763606A330
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40763606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wmtA+DLO
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3be89e2dd94so42965651fa.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 04:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548182; x=1799152982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CqAvHaXCVsQHjtgOSFayrbpHJiEQ+1k6m2VvKBwonQE=;
        b=wmtA+DLOgRS/3/+ZS88BmLiKv1NAbjnEoLJgD3cNv9FQdKkG8kEDrmZLCNh+OVdJmg
         r1z15AMxLjffOKB/Rhp+kBGkBDFxFwY0POn9dWTxpvAC7ye/S2WoRzYuOf83wTEa22/L
         4FF3cGTHomwtxw07hmvn3ruMynwYk20vdp5YgM9UrHoV+lNRo4MUbxAJ0YRSio9CV5rK
         FToNntVsnLwg5eLlHSheWusSlvWL8V06i5gGHwVSsqifWWyBJIPZPIBFbNJuz32v87HW
         TpNRFUEZF+sdOlkFnM2RkBzB6s5bectRJz5/d3OAd6e1wbwhP4s6zvZwInMzrJ8h4EiM
         PzKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548182; x=1799152982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CqAvHaXCVsQHjtgOSFayrbpHJiEQ+1k6m2VvKBwonQE=;
        b=E0V0YjYgevr3J3jE+tF6T4bN8vfrrdwMnXmZ3EEk8JsOMDwr1aQp35W9+3u6+bQjaY
         rFogJX4QojI6C5q9r+QwbG5e7/IodrZ5ECD6W6zxI9JMFTH0MiTp906xhpnZy2lPs5Pq
         KROblqQtzVmfczIahqF1dcX02mhx1JBwD8qcpYFtDFPODDJVXCKcsj5b1Cuk7zPe3BYy
         n7YvM3Di+98OM/FVdP7y3Xp/MUtauei2ssgC4xxiF/7DMQNdlWo1uvSMNRVzDsCP3ndd
         Pf6y9X4p0lQ42JlxkQH/BVNfE5367pbp22/BbblEMXJFbmUEulVM2OQ67Vgy52o7p74G
         IEFQ==
X-Forwarded-Encrypted: i=1; AL+hErEasqYGvZy/RmralvghLDiuXMIGcOZQLJJ5vDAr0tKpfj4Yd5n/lAjBrNa+22DF9LgL4fTHZ/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnziBEww2/CWFVvaZrcxMpavAa7+4sC+iqN0sjLTOrg4IUTpru
	RKxFbC86f0VlBmF5RNYMCOTqPC69bhxn14XazCI0GQ7Zf9VDhmYF6J5N
X-Gm-Gg: AZFdTZerseQgavWEnpnh046d8g/3IIBB7aplhPrj2QjN/AM/NkAAg1fCs/wIpozEc1r
	oD1niFcJTiLPxA0Me6L6h1jfIZO9RWRNJTntlLl6WFFwQWpDrrrm9gTgQPX/UYCLLHqK3Inhjf4
	slK647lSfAl409XqEImUcu/GV7g69JaF8D6wmbBmjg3jVQD/md0iHS+qIgruF0uTS9EIQHZlWr1
	RDYUAr4ZSNvSSPnvfHESBFZCjU1V416p0JOaEt/cUGkTjEpKdWqQlsIPr5heDDLlmcbahFTYf5n
	EvXaFBMmVLUOtrcZL3VFYsq+wsbNa3BxyZ6T6hlmQOJYeynlOkSylxvCIkQg/Cf5t06aWGA3gDy
	ld2iPJdljsChipxqTdNpqGc9AiCkf3Ea1HZ9V/khuU9Itxx23jlGg4qxUbfPbzH2tfdgTHvN9bv
	TpjYM27uJv8NYG+igq90A8ukYE/wxnZkDQXHT3RbZkCZ8/QE/RPTV24jDpPkoVK3/Im0p0Y7vUR
	HOK0wNEBOkmUYOI2WPCGV/gKjoL6IK4r1rvX9C5WrX4UV3mGRRAS+cr7QZwTTf6IbwAmlvu4N7F
	qL3Ng63qZmB5kxcUKnimtlNLf81RvR/5qdDouJuCiWGeUek=
X-Received: by 2002:a05:6512:3a8c:b0:5c1:5978:863e with SMTP id 2adb3069b0e04-5c5a40138edmr8022496e87.61.1798548182151;
        Tue, 29 Dec 2026 04:43:02 -0800 (PST)
Received: from pop-os ([185.229.191.36])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5cef219dasm3266557e87.57.2026.12.29.04.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:43:01 -0800 (PST)
From: Dmitry Bulakh <kudras3rdev@gmail.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH iwl-next] ice: document minimum Rx and Tx ring sizes
Date: Tue, 29 Dec 2026 15:42:25 +0300
Message-ID: <20261229124226.74812-1-kudras3rdev@gmail.com>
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

While validating network configurations on an Intel E810, I found
that ethtool -G rejected a request for 20 descriptors. Neither
ethtool -g nor the ice documentation provides the minimum ring
size, making it difficult to validate configurations before
applying them.

Document the 64-descriptor minimum for each Rx and Tx ring and explain
how ice rounds requests up to a multiple of 32. Show how to query the
maximum and update the section title to cover both directions. Keep
the old section anchor so existing links still work.

On an E810-C running ice 6.12.105-tk.373-default, ethtool -G rejected
63 for both Rx and Tx. For each direction, ethtool -g showed 64 after
requesting 64 and 96 after requesting 65.

Built the networking documentation and checked the rendered section.

I used Codex to review the ring size checks in ice and draft the
documentation and commit message. I verified the behavior on an
E810-C using ethtool.

Signed-off-by: Dmitry Bulakh <kudras3rdev@gmail.com>
---
 .../device_drivers/ethernet/intel/ice.rst          | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/Documentation/networking/device_drivers/ethernet/intel/ice.rst b/Documentation/networking/device_drivers/ethernet/intel/ice.rst
index 928ebd6c8..9acc941a3 100644
--- a/Documentation/networking/device_drivers/ethernet/intel/ice.rst
+++ b/Documentation/networking/device_drivers/ethernet/intel/ice.rst
@@ -1197,8 +1197,18 @@ optimization is required, we recommend experimenting with the following
 settings.
 
 
-Rx Descriptor Ring Size
------------------------
+.. _rx-descriptor-ring-size:
+
+Rx and Tx Descriptor Ring Sizes
+-------------------------------
+The ice driver requires at least 64 descriptors per Rx or Tx ring.
+To check the maximum ring sizes for the interface, run::
+
+  # ethtool -g <ethX>
+
+If a requested ring size is within these limits and is not a multiple of 32,
+the driver rounds it up to the next multiple of 32.
+
 To reduce the number of Rx packet discards, increase the number of Rx
 descriptors for each Rx ring using ethtool.
 

base-commit: 2d73360eb25127100aa6067cec588800b6b83b67
-- 
2.34.1


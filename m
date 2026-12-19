Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690813;
	b=tBR1LWRTridWxvK0nTI6lGBqHDVq889F/E6ofP4fJ2AGlmH9rWmQqwbfb+M/URnTVc0z
	 upxAy52VziSL+WZLy2KfAgqXiPYPCb+Vd16zneDnDqThffSOLPUcA/xyZ8B2z5Xz6Oj2p
	 srRvCu86Id9TFTjk3CYEFRaIbUoJjPVjvbSGla1ygF+enD7SFFjYIrV0QcKxtaC3wTfQV
	 EiBlFs2ClMJNdFCn7JCiDfjo1/jKVAR4sQP4SWfA18vZFE1c/Yu3uqLLX54l64dlKx6rl
	 Cz7ki5lZ4VthBTcQGaRCvOG/LQBFDoKI/9BX2E8V1mQLND5er8RW25GrhBSWAoKQl3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z8jvpjWEfzvLy1LEuNeeSxoW9qa0VqiBAOPdt/I2oOM=;
	b=vG2KmXE8dssUSnOPpNv2rAXlYaYfVA//nXravQB0gIrqa9u5Bb2RZfLAYMifN9r/jGCO
	 77u9/2vyM729emHJRlqu1tEw3yV9VJ/KIEjoZa1VAY4sjJy1w3r0U0uPny6msLmeXOYMl
	 EBB7/oEOCBI6v0DqI3mjrU1gEIrn4D3A95kk4FnKojAXKIIw02Ascag1zpk2GQuW/4UO9
	 i2Ng74cyNjdWDbZfFcWePv9+SPs6PTEVc68UPBnXU1bKGmrJKl7KLeskGDctHCt41XVnu
	 6HREpdErs5b8N/l76ywrQelUgN5Jq/5rnqnQFyqk+QSxPWO0QF1FviF/zjAWzIfnJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvbVaWxV;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDB3606A683
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CDB3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvbVaWxV
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so3569418eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690812; x=1798295612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8jvpjWEfzvLy1LEuNeeSxoW9qa0VqiBAOPdt/I2oOM=;
        b=pvbVaWxVl/kv4W3DAtuaGxo0xjEOJKf+t65+lmo995/gWQTEXwW4P2mDqDEEKJ6C4/
         rrRTfY8ULBDSJaIX+UwgwCcfCVLpQ/1WSclj2mTQLRWf3H2fw/FOJL+jwcqSx3VxuPeG
         79/+ddfE/LjrYIXCmG1dMYoe8duCQUHl9RbMjN/mprP5HurR31wsSphHJJjveBLneGOb
         v26OTW2yEJJR6kgUAKMDe9ONWIOtFiU4vhCYtDd72h7Ikitl0wnilqTV3us0xJuCgurz
         hwuoiZpM6WSGGiooYrTFwnBak2coqJISuJ3akVTUwMYazX3gnJZjy5n4Dp63zgSZuiIo
         umnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690812; x=1798295612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z8jvpjWEfzvLy1LEuNeeSxoW9qa0VqiBAOPdt/I2oOM=;
        b=P6MjC3dPx1WZKcrciMSzL5YtlsPj9PwsKCVsRvslIaqu45Ey+0FO/egjtZ+q9FOMmY
         fdF5cJL5kNEECErwqBhjOP1vunqqWqC2p0NKtpzRDII3/VwrHm/Acq4YqQ8g4+3Is3bM
         gANul2j+llwIsdsHA0wPygQThZ76SC8NOAEflwiw65vUjkMijSYhtw8XfITQ247EZk00
         WAWtcEoA4aYV+RJo/c8lH0tayPgUDWvykLeQo5zWVw0Y0qvB91D5JTK0J1X0p3tLlkP4
         Idug3SfJ/8/h8sPtjaFK/nduxJ7B5Gt3DufOkyUKIaDdsHkoFbH2cHgxVKbS4qKk1Lnu
         y+dA==
X-Gm-Message-State: AB4q+uHOcofQ9D+Tojc8UH9Y/eTKBahgBDzQuX0zV34kK7nLGIizQ5+i
	xdQdW5J+oH2QU9TqrlFvAhIjrRG8exZEzQSC1oxAPAKLkkNqQd01gqTN35t5CfO87/0=
X-Gm-Gg: AZFdTZetZHOGJsnjCLKoeH2uum26ecbdXQ9MJoiX4Gk5/ZVJ63zaXyJjcH6OJtFTMV3
	YVEElUCBRdD6/auDS4BOyz+nqtXg3pSu8GbwCdZUfg/IYd/hYa0BTT97aPT3wECkHkPv4jP3FhD
	s69ZJwo+XyqWU0jvjobuH9hF+9Bj6jV41Lhw5M71QYluXIaYwxRhghq4M0GBOGa/GjucQIpDMPF
	tQ7VRKp1Tt2gQeeRG4TnuzHE7aeIr0pQXDeRdNXiJSFaqJkzXdXtK5erbLzQhqjb5noiqZ5O/YA
	5vcxkPhEo/CL9aQRK36KM1echOjC/4vL4xrWdjluNKMYhnRm36d4eW4I809L9LD+UuKkGO01UfV
	0W7+vqgSOpYsqsHZ4Rn6BOGD92oU3FiIosVvnWyJspXBpzuHzGrOuWQeztHR76BVI8X71TiA93r
	DWb0RDSOkcXU/MVeqd3EqC2izxlwwxfzW5k02Gs4fFbRftqNUCFNJE8+FJ/nmWyY9Ep9lwfy/oX
	p7FjHWsy1pKlXD8RSw7KOw9UaKuqfob/LGxM+310WyMajA7NXgHqB3+KMs40R7DVwo5fURhMBTF
	cgg/Abet/UMpHsh7ce5Y0bjLywDiypQRdunXSegkPmOsXPmVm5n3sJoqSb03pFLhk+Ei4if703e
	k4fV2/2/0taXk07LvA4RcS9+itwPTc9S+oPo7/0sguqmLnxuzpoIciHlAZEBJnmt3xd+fhNyPwZ
	wl6OgWVaZf1NkVynZcGMYry0eoE7SHCzyJX9mDfD4O
X-Received: by 2002:a05:7300:545:b0:387:cb1:2214 with SMTP id 5a478bee46e88-38a9a3adfb8mr3051393eec.22.1797690811631;
        Sat, 19 Dec 2026 06:33:31 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:31 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com,
	milena.olech@intel.com
Subject: [PATCH net v10 08/12] ptp: ocp: advertise only selector-supported ART frequencies
Date: Sat, 19 Dec 2026 06:33:14 -0800
Message-ID: <20261219143319.46964-9-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219143319.46964-1-ahmadexp@gmail.com>
References: <20261219143319.46964-1-ahmadexp@gmail.com>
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

The generic DPLL capability list includes IRIG-B and DCF77, but
the ART input and output tables do not offer those selectors.
Advertise only the 1 PPS and 10 MHz supported by the ART tables.

ADVA and ADVA X1 have their own selector tables but still use the
generic capability list. They also advertise frequencies their
selectors cannot program. This patch changes only ART; the ADVA
capability mismatch needs a separate fix.

An out-of-tree host test checks the list supplied by the ART code.
No ART hardware was tested.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27445212/
Link: https://patchwork.kernel.org/comment/27456772/
Link: https://patchwork.kernel.org/comment/27470199/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index d42acbaa66353..c04ce3d46766b 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -299,6 +299,11 @@ static struct dpll_pin_frequency ptp_ocp_sma_freq[] = {
 	DPLL_PIN_FREQUENCY_DCF77,
 };
 
+static struct dpll_pin_frequency ptp_ocp_art_sma_freq[] = {
+	DPLL_PIN_FREQUENCY_1PPS,
+	DPLL_PIN_FREQUENCY_10MHZ,
+};
+
 struct ptp_ocp_sma_connector {
 	enum	ptp_ocp_sma_mode mode;
 	bool	fixed_fcn;
@@ -3140,8 +3145,8 @@ ptp_ocp_art_sma_init(struct ptp_ocp *bp)
 		.board_label = NULL,
 		.type = DPLL_PIN_TYPE_EXT,
 		.capabilities = 0,
-		.freq_supported_num = ARRAY_SIZE(ptp_ocp_sma_freq),
-		.freq_supported = ptp_ocp_sma_freq,
+		.freq_supported_num = ARRAY_SIZE(ptp_ocp_art_sma_freq),
+		.freq_supported = ptp_ocp_art_sma_freq,
 
 	};
 	u32 reg;

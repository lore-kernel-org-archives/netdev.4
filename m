Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895019;
	b=N6JSvKcf+noNxWwHgH8UpMaPF2CJBkdeLvHOHKl+QpJ70M2siAd8jfG8FFP7pAoBFE8P
	 Fd5E59UGLUi+CHg2zv5uyzQipR0Pr5I13v9vfEzF/mlTzi37qoEzx+5rmZYIZXBKjAcGP
	 l8/8RSDXaeyORIVV9bQwI92QhtFh4ap7tO6dzujeS5SvsGwCdAqqCd3swoUji6qAfVj9w
	 rYvfIiEh/8YoR7JlZDWeiH7xRySxj4NTrt7FbgB92xlZlDWuHFci8J8UxBj8KnIBXFmL7
	 ev1hJmh4kFvqO4ESFF6KIyDPL7ZQAySHxJkbOlRUdVryrbTHB0mW1QGGP8TDha80QQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mF7LEmK8cbHbqrhFWh60GNl32xsBSrjQMXzRqnReRo8=;
	b=R4mybH4w7iXMinUF4cwDRETingOGMJP2LtmPzB3MRL+V+x4GPvMHHU9KSe1DFLrE0cmc
	 PZY9hv/m2q/2lC28akru4V6aUkmJS9wIIMPs4jyK0pysanB3BCMiQXbwiEdqxHXUSyXm6
	 22x3xRCnSyDUzaOOFID1qbTOtYjuGwLD8H8ypzzujTQvIzSSiqRINGZIjToaL7Eq9+hYG
	 37/lBO3GMxVNyViGVTh6F3y+jCpw6/kVQLzBjXlM03yGm4vZg0FvtS6K2C1jAGPEicIp/
	 RpZIDLwHZcfipiPQJLDm45X97PAG+xNdTr5dYNA6aTDbOKJaTUB8b4WbicEnBBA7HXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duxvoq4M;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AEB606A33D
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36AEB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duxvoq4M
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so359993a12.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895018; x=1798499818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mF7LEmK8cbHbqrhFWh60GNl32xsBSrjQMXzRqnReRo8=;
        b=duxvoq4Mlz1vBoy6yDbZEgsQ3LsYoxIICPtBevLwh4LSZQFlwV3U4m7buBs0s8NSzE
         MIOeiWPvRiR2L1bFfPAgaCGI++N8ZX1jDMZ4iR8hCTV4v49/oGQ4ZDrj/vy0x5EIQw94
         kP00m1U966wUquDgAZSPPFElXg9QFL/YfMAfPWM4TOmt3rOcawp7zRkr0MA/Qh9Vo+4k
         Pi9V1jPmbR0Lh8sX2cjzelSJK45sNO2PwJns9tl0cmXd+EZz8kG2fG5Eh9gjPvsSCzge
         CUrodVA92EiPwaIojJNOZE/Pwww4ka6FUDee+y0FU0xJoqFPL94/oWXbRmmgHF6uv/Fw
         CN+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895018; x=1798499818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mF7LEmK8cbHbqrhFWh60GNl32xsBSrjQMXzRqnReRo8=;
        b=gKFQH7bO8+LxdqT+7kOxs++i0SPTC0wTa+guZMwUqQHzLWUivUdrQ499vdVHJ8UfUy
         VoJ9+UT1U1ewVbQtq6562HaEARbkazKDilnG4Q96/aNNJMBFFId8aK6gNRoXC3a7q3R6
         6WwWauyb+GjeDch7w+kVfOPhdz9Cb/UGYeXodYztr3NQrUw64g+NNSKxTXXL2CfqqVgZ
         f+cMM1ptBFvYoO16zBUQpv3vO+6PeSM4n6ommcPD3qCLFD/SfmOGBW7aT78j+e6AqCYb
         0CREeuUln+ycrDN1XlHbTR3NZXbCRpXeRtgV2Ttz5iQsmSd5WPLyUt7SXg+pMhyOAPLQ
         hOwA==
X-Forwarded-Encrypted: i=1; AL+hErH0st9V4EkOdOV/HQPefdLlldSMY2LXXlH/YyezYJyZypi4Li/DiObWO/aTa3TnLAM4X6HNzLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn/kZh1/TzpRQnS+Uh9xHQh9tVeeoSTnBd5oVC2Eeg6h/8EWW4
	F8cdJO2uawxQgKF7WeM4lSh/A3amJ8y3349iXNdteQoXgen5n3LLgERo
X-Gm-Gg: AZFdTZeTyEXtf9Tc1/sSkUHRJTxemslpJve0ELeRVKrblpIuzCrZ8Nt+TOs3FWVwCrc
	ifapMNZGRT/evWwnK5fEzBisywNYuO1yMUtagtx2Tk+acsNDyyWQ9rjzpzcB7wvgXkkanlWMm/Y
	NbQXRc2A+W3BKMrQRxt56NseqFFvr9crZxDvJDX1Px7mC5HxM+V5Hrw6zxdnClVxPN2P/B+8R9L
	UYAfU52q+37LZEl69OjgDIj3hppxMsEf6zbWV0WpXAHmdgMMdLujzCdT+IUujT8pSoTgMfNj1K5
	TnhlB8GpQML651SGAb6wLGGQckIjGOPiVQg36uODj5T8LrACdE30v9uCVcN4wz34bRiuofInOuN
	/82Zyl+BqjyP6u83bmLWRkoqvbGEnYUPE2W2EzwIuJq2+vUuQ5EBbudD51mR5fWuIlAacBCqPYy
	+0YOeMkoMG/N/W7AW+z704yWXih7eOpiAUFcELiuB0FyO5ZDtnWBdRXcEsACqJizhc+SUwa6NQG
	+G0vzqd7KyVB+2EmB7rnK/hqmmOXDH+0KCe896DF7Ll6PrNmMIa0ihcJmjdiyujL3rKImRdiwHD
	Hkli4OhOCqM8HQR7BnA9F0R21mnQBMUr/IbYCY4yCC9dT+Gc3j3MHNOTqIcZQn5u4Ax5+EjGjIK
	lcuxO+MzuGAseFAKvzgsMr74KMlpLSjb96take9ben3cmpSQ4qLWLGiY6/Q==
X-Received: by 2002:a05:6a20:488:b0:42d:6bba:ed3f with SMTP id adf61e73a8af0-4306ce7b367mr969093637.47.1797895018437;
        Mon, 21 Dec 2026 15:16:58 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:16:58 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 1/6] bpf: Bound the index that bpf_loop() passes to its callback
Date: Mon, 21 Dec 2026 15:16:38 -0800
Message-ID: <20261221231643.4148390-2-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221231643.4148390-1-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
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

bpf_loop(nr_loops, cb, ctx, 0) calls cb with index 0 .. nr_loops - 1, and
not at all when nr_loops > BPF_MAX_LOOPS. The verifier gives the index an
unknown value, so a callback that uses it to index an array is rejected:

  u8 table[64];
  static int cb(u64 i, u64 *sum)
  {
          *sum += table[i];                 r1 += r2 /* r1 = &table */
          return 0;                         w1 = *(u8 *)(r1 + 0)
  }
  ...
  bpf_loop(64, cb, &sum, 0);

The read of table[i] is rejected: i is unbounded.

Give the index the range [0, min(umax32(nr_loops), BPF_MAX_LOOPS) - 1].
The bound holds for every call, so it holds for the state the callback is
verified with, however the calls are joined.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab..9dac2c117d0 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12968,11 +12968,23 @@ static int set_loop_callback_state(struct bpf_verifier_env *env,
 				   struct bpf_func_state *callee,
 				   int insn_idx)
 {
+	struct bpf_reg_state *index = &callee->regs[BPF_REG_1];
+	u32 max_loops;
+
 	/* bpf_loop(u32 nr_loops, void *callback_fn, void *callback_ctx,
 	 *	    u64 flags);
 	 * callback_fn(u64 index, void *callback_ctx);
+	 *
+	 * bpf_loop() passes index 0 .. nr_loops - 1, and makes no call
+	 * when nr_loops > BPF_MAX_LOOPS.
 	 */
-	callee->regs[BPF_REG_1].type = SCALAR_VALUE;
+	max_loops = min_t(u32, reg_u32_max(&caller->regs[BPF_REG_1]), BPF_MAX_LOOPS);
+	bpf_mark_reg_unknown(index);
+	if (max_loops) {
+		reg_set_urange64(index, 0, max_loops - 1);
+		reg_set_urange32(index, 0, max_loops - 1);
+		reg_bounds_sync(index);
+	}
 	callee->regs[BPF_REG_2] = caller->regs[BPF_REG_3];
 
 	callee->in_callback_fn = true;
-- 
2.53.0


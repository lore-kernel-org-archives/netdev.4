Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105052;
	b=KFiSeqXgjEB8LF4esAC2HTNgu9a3IJNfpwKlPWgP4B1s3h/+Cm/x8w8/iYzp2Uxzvafd
	 2rrGWkqfnWZyUcRUIy6Cb2t/YYqRLACc9/0wt+EcnwP8tREznsVZ/NkJsR2rJ1HVUq5M2
	 +Fn18BOMGKq4/HMEXlwrAcCpvJc+zU+MByIJPU99L/vt0IhTBYfa16HUEOVf+T5IpTG9G
	 4SipEA+aOlJ5HO2XLlMTDT581Tmi1Iq+XvmCvJnvlwBXSoF4mvA5xrpEoxv6yI3DFB7no
	 ydu7FG29CiHb0HPF9Dhq8s9DO7At6M8ZiUyrzYx8kjtvDxF321reo4fGcEz/4n4/3ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105052;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/WJgpmBdTis1FVrfIu620ReixxNyDBpYIiSDZpOH5bw=;
	b=4iLo1EAdUJsfX2Hvan+tgimZdKxgVxcONjJQURD1/DwUkGB4GF9fniXjnaZCmOauO6W+
	 Qys2LL73SWeyEqELnY3guN6PswvHArY737ZfTWhVIqSRjcIbcNptD7RRP9S0l30s0Nqc7
	 Wwgtj03TNlG9mPlBGknAOdiWO49DUbEvT0AnBv2VXGheLdN69QyR7uGz1rEcRZvNdVypI
	 OR+DA2g8Ud7Dj/GkuR6ipqauexoYnadDPLp8Ualhm3G2TFtpBNeXKzeScK3lqWAdINELy
	 AM8PhPtlVKvwS3CCB8eLaRlztt+2g6q5Dpu/PMy14fgVZAAUoiBXIH032HB8AW/xEyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EDE606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 09:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 9de212c0ff7d11f19a56ed5b684f684d-20261224
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:6bd9195e-8465-4fba-b7f2-2ff37098911e,IP:15,
	URL:25,TC:0,Content:-25,EDM:0,RT:8,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:23
X-CID-INFO: VERSION:1.3.19,REQID:6bd9195e-8465-4fba-b7f2-2ff37098911e,IP:15,UR
	L:25,TC:0,Content:-25,EDM:0,RT:8,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:23
X-CID-META: VersionHash:7db8b62,CLOUDID:e6ea46af7a53ebbc5daffbc91ecbf7bd,BulkI
	D:261224173725XST2VH6W,BulkQuantity:0,SF:17|19|66|78|102|127|153|865|898,T
	C:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:11|82|1,File:nil,RT:nil,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULN,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9de212c0ff7d11f19a56ed5b684f684d-20261224
X-User: zhangminghui01@kylinos.cn
Received: from zmh-y9000p [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 185059952; Thu, 24 Dec 2026 17:37:21 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net] tcp_cubic: validate runtime beta changes
Date: Thu, 24 Dec 2026 17:36:47 +0800
Message-ID: <20261224093647.671557-1-zhangminghui01@kylinos.cn>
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

cubictcp_register() checks beta at module init. But beta is still a
writable module parameter. After init, root can write an invalid value
through sysfs. cubictcp_recalc_ssthresh() then uses it directly.

If beta is negative, it is converted to unsigned in the multiply and
ssthresh becomes very large. If beta is 1024 or larger, ssthresh can be
equal to or larger than cwnd, so packet loss may not reduce the window.

Keep the parameter writable because it is already part of the module
interface. Add a module_param_cb() setter and check the same 0..1023
range as init. Use READ_ONCE() and WRITE_ONCE() so a loss event sees one
beta value and does not race with a sysfs write.

Fixes: 6b3d626321c1 ("[TCP]: TCP cubic v2.2")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260930100937.206377-1-jiayuan.chen%40linux.dev
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---
I tested this on x86-64 with QEMU/KVM. The baseline and patched kernels
used the same config.

 * Values from 0 to 1023 work. Existing hex and octal input also still
   work. Bad values (-1, 1024, INT_MIN, INT_MAX) return -EINVAL and the
   old value stays.
 * In an 8 second TCP test with netem loss, the baseline accepted
   beta=-1. The max cwnd was 4193280, ssthresh was 4194303, and there
   were 30911 retransmissions. The patched kernel rejected the write
   and kept beta=717. The max cwnd was 20, ssthresh was 18, and there
   were 391 retransmissions. I ran two more pairs and saw the same
   pattern.
 * With CONFIG_KCSAN_STRICT, the baseline reported the
   cubictcp_recalc_ssthresh()/kstrtoint() data race twice. The patched
   kernel had no tcp_cubic data race in three runs. Each run did more
   than 82000 sysfs writes while TCP traffic was running.
 * Bad boot parameters are rejected and cubic still works. Valid boot
   parameters stay.

checkpatch.pl --strict is clean. make W=1 net/ipv4/tcp_cubic.o passed.

 net/ipv4/tcp_cubic.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/tcp_cubic.c b/net/ipv4/tcp_cubic.c
index a88e4bf86150..2ea21e7ec955 100644
--- a/net/ipv4/tcp_cubic.c
+++ b/net/ipv4/tcp_cubic.c
@@ -61,11 +61,32 @@ static u32 cube_rtt_scale __read_mostly;
 static u32 beta_scale __read_mostly;
 static u64 cube_factor __read_mostly;
 
+static int beta_param_set(const char *val, const struct kernel_param *kp)
+{
+	int new_beta;
+	int err;
+
+	err = kstrtoint(val, 0, &new_beta);
+	if (err)
+		return err;
+
+	if (new_beta < 0 || new_beta >= BICTCP_BETA_SCALE)
+		return -EINVAL;
+
+	WRITE_ONCE(beta, new_beta);
+	return 0;
+}
+
+static const struct kernel_param_ops beta_param_ops = {
+	.set = beta_param_set,
+	.get = param_get_int,
+};
+
 /* Note parameters that are used for precomputing scale factors are read-only */
 module_param(fast_convergence, int, 0644);
 MODULE_PARM_DESC(fast_convergence, "turn on/off fast convergence");
-module_param(beta, int, 0644);
-MODULE_PARM_DESC(beta, "beta for multiplicative increase");
+module_param_cb(beta, &beta_param_ops, &beta, 0644);
+MODULE_PARM_DESC(beta, "beta for multiplicative decrease (0..1023)");
 module_param(initial_ssthresh, int, 0644);
 MODULE_PARM_DESC(initial_ssthresh, "initial value of slow start threshold");
 module_param(bic_scale, int, 0444);
@@ -339,17 +360,19 @@ __bpf_kfunc static u32 cubictcp_recalc_ssthresh(struct sock *sk)
 {
 	const struct tcp_sock *tp = tcp_sk(sk);
 	struct bictcp *ca = inet_csk_ca(sk);
+	int beta_val = READ_ONCE(beta);
 
 	ca->epoch_start = 0;	/* end of epoch */
 
 	/* Wmax and fast convergence */
 	if (tcp_snd_cwnd(tp) < ca->last_max_cwnd && fast_convergence)
-		ca->last_max_cwnd = (tcp_snd_cwnd(tp) * (BICTCP_BETA_SCALE + beta))
+		ca->last_max_cwnd = (tcp_snd_cwnd(tp) *
+				    (BICTCP_BETA_SCALE + beta_val))
 			/ (2 * BICTCP_BETA_SCALE);
 	else
 		ca->last_max_cwnd = tcp_snd_cwnd(tp);
 
-	return max((tcp_snd_cwnd(tp) * beta) / BICTCP_BETA_SCALE, 2U);
+	return max((tcp_snd_cwnd(tp) * beta_val) / BICTCP_BETA_SCALE, 2U);
 }
 
 __bpf_kfunc static void cubictcp_state(struct sock *sk, u8 new_state)
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687193;
	b=cjAN187eQpXLmjtHO99y4KRtueN7V6AziWiMb1cm8T3OlQNwgzx/DMKGn7BvxdyFsKCg
	 mh+gP/73kEr9dB3Uh7ckthUaBqjIGeGYPJ1Kv4pwtwxIbqccugPCGeALD/d4QZUmXurlk
	 AQuZDc80ycKp/aTpeus5xhodgDDL2Vw4T6C8VCnnuhKnV0Scy+PAZIz1MJgJ4i3Y+Y27h
	 SB5Ft3zNIlCh3bOVlq79tKEiZG6fqMnk2SCUSZIpirypEuJJ/ny4z2x4CzfdNY1pSfJs4
	 1DQsawnQwBBcWP3VHpeZk6k/pHyytFu+0h8NMJOB82/96h0sxCRGAZxslg5o3wRWyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687193;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MKQDIgMLg1pCya4VhuzQrN9dLxucSl4jHvC6kx/Vm0U=;
	b=n/Jm+jk2HdUoRRxOOB/IUvdel6TLk4rVvjqV5EgAYgRAHHjNvm2FtkXQFs9Z6XXrtY1e
	 +ptDBi9X9J0uW3QTHiQfEM8I2ExQYAM8Urno1KhfiXfKz3Rz3oVRJykjYNB4DeUeS2tUy
	 u/Pi3/CQA1lhwYTD59rADNFT81uRzgO1JkpYHo4hlXT4EnOIxxAsTHWg68pMvily/sC7E
	 ih6RCz0vOKKQrG8NmP6SLfC8PWFL2qfHxxkadmaFc7BXFuBNCv4t7poJGw3RkDXYGtOWr
	 E43pR80LfkRUKDDPHaEd6roLb2eBupl97TJb0UQWbtslWfsZI0h23lXWGIvBjBsT1Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96642606A685
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96642606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 06740f6404c911f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1d8fd190-f989-4f83-bbcb-3b32ca918b4a,IP:20,
	URL:25,TC:0,Content:-25,EDM:0,RT:8,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:28
X-CID-INFO: VERSION:1.3.19,REQID:1d8fd190-f989-4f83-bbcb-3b32ca918b4a,IP:20,UR
	L:25,TC:0,Content:-25,EDM:0,RT:8,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:28
X-CID-META: VersionHash:7db8b62,CLOUDID:5f1a8d27c3b9c781137e0737ea1c32de,BulkI
	D:261231111948AAW36IBO,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:11|82|99|1,File:nil,RT:nil,B
	ulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR
	:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 06740f6404c911f29a56ed5b684f684d-20261231
X-User: zhangminghui01@kylinos.cn
Received: from localhost.localdomain [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 578288207; Thu, 31 Dec 2026 11:19:44 +0800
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
Subject: [PATCH net v2] tcp_cubic: validate runtime beta changes
Date: Thu, 31 Dec 2026 11:19:21 +0800
Message-Id: <20261231031921.338100-1-zhangminghui01@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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
interface. Add a module_param_cb() setter which validates the 0..1023
range. Use READ_ONCE() and WRITE_ONCE() so a loss event sees one
beta value and does not race with a sysfs write.

The setter is also called for boot parameters, so beta is validated
before cubictcp_register() runs. The init-time check is dead code;
remove it. For CUBIC built in, an out-of-range boot value is now
rejected while parsing the command line, so beta keeps its default and
cubic still registers; previously the value was stored unchecked and
made cubictcp_register() fail, leaving the system on Reno. For modular
CUBIC, modprobe passes the value at module load; a bad value still
fails the load, now during parameter parsing.

Fixes: 6b3d626321c1 ("[TCP]: TCP cubic v2.2")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260930100937.206377-1-jiayuan.chen%40linux.dev
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---
v2:
 - remove dead beta check in cubictcp_register()
 - document boot-time behavior
v1: https://lore.kernel.org/netdev/20261224093647.671557-1-zhangminghui01@kylinos.cn/

Tested in qemu-system-aarch64: an out-of-range tcp_cubic.beta= boot
value is rejected at parse, cubic still registers, and sysfs writes
re-validate the 0..1023 range; a valid boot value is kept.
---
 net/ipv4/tcp_cubic.c | 37 +++++++++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/net/ipv4/tcp_cubic.c b/net/ipv4/tcp_cubic.c
index a88e4bf86150..81f37fa68057 100644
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
@@ -505,10 +528,8 @@ static int __init cubictcp_register(void)
 
 	BUILD_BUG_ON(sizeof(struct bictcp) > ICSK_CA_PRIV_SIZE);
 
-	if (b < 0 || b >= BICTCP_BETA_SCALE ||
-	    bic_scale <= 0 || bic_scale > INT_MAX / 10) {
-		pr_err("tcp_cubic: invalid beta %d or bic_scale %d\n",
-		       b, bic_scale);
+	if (bic_scale <= 0 || bic_scale > INT_MAX / 10) {
+		pr_err("tcp_cubic: invalid bic_scale %d\n", bic_scale);
 		return -EINVAL;
 	}
 
-- 
2.25.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684432;
	b=emoB0Y2YGmI4AzgK5lbanlolIh+QD6wKWZ7GPahTEF1YhkKKUMN1a/12r8UWsJautQGL
	 uyW+cuAcJpzhume38fNa3dzLXpGtS7qiCliaY57REfobN0dWRnJK/96eeQbhDdJadRdhR
	 rvPe7wznmtEfijrFKny0TaSDyuPwrWD9k2+OOiC8PzL3p5fOe8wmQ0jbe0gyo1uTilmUO
	 ohAw7T7ou9in37/ZftdlS9Rr5/4fHeLYwvkTbZyYEuCz7AB5N4vX7y9QEysLOk3QOLK7m
	 IBGp5yaC6crSYLylNInX3knp5yt2UoeoCxlYlymdsQ3DivMEoAhoOCaidOpXT/DUuqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pjluYBZcqkkHn7q+oF5iQKu8okaxL28PhaY9AYkMoQM=;
	b=qTCzJEfwTMzP6QG8Q+DV51JVmXF1sosceE1LATJYSZ6+cY7EYuqafzqwNB8r2RXzh45y
	 fXZ+fawiqIhfZHWFFvg6QQLEQ9Xg7BsDhUJ8qIP7/iDUv6t/gebG4AT14PK7Re3p5e1da
	 w9J72TRrPJyZKKVN4HEePChp1kSEUFgtQJxqVReS1jNCe5zwc4ZQUv6TIZjoBlukAIAIx
	 zQ66lo5h8Q+rrGJs9yMb7tEoWDd9HYTvzjCxzNIU82rLNmAFLQfkJWG7c0RKlcRWV8Tq+
	 jOP6hweJAALnNhl9fBOQ2W9qF4Bj40vWvcST2su2YT2eWMJpV5O2k+aOo6u+cictIAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qbur1Rtr;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9060D606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9060D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qbur1Rtr
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ab487eddaso2382806eec.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798684431; x=1799289231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjluYBZcqkkHn7q+oF5iQKu8okaxL28PhaY9AYkMoQM=;
        b=Qbur1Rtrr3d8ulCs2DWJH1CLWnHGbRWHQ3X6I0DK80p2aU1J8hkchrbDc0x0aYlolY
         vE5+h60/dpgFiqvEvegmh9ErHc1gx9mndY4x8CGWesVnn4mwu/cTU0LiIVc9kwsGGmfX
         tLUCTt4xufRBvC0/Q2P68Z+8+YmNvLlsW9uHEygL+mWRJwqOMedBgEWuydAHfVP9A+jr
         xrZgp1oHv5epwxh57LZvGQZB3bTHHHTKf22mpjwaSVO6aZ3Wp29pqZLPbvHNNdGwlQ8d
         TxRStjZyq0cP3zinKRNDPZZQXQyF2ESmi0b1WQH989QwIu+NuTBc/LL11gklMqgQpelL
         HmBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798684431; x=1799289231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjluYBZcqkkHn7q+oF5iQKu8okaxL28PhaY9AYkMoQM=;
        b=FP+NcFWf3egd/2FacttyqjXIX8FfQbiGOiBPt20EQwsHzYKYuubyq4MvR8DZ3Kfc9E
         FexfdEwLNVgzi4YSxxjLTg5JnLVXaEf13uR9c6naeudlQT19xrrGININvUfq5fyrzs0G
         B0ldARqmBdvf81p7L2//jEjYJquZ1iCHoqwN44D5CwWLWbWthVyH1RJTTEZvwbQgWrI8
         2NBn1Jx+SBmVeWSElPlSKvYTJ+rV0sbNDmqXbJuAKU5bC9t9ms2fNiHwzTxxtnsh4jv0
         DGyfdGRk+TM9D9qL2CBxshuip9KogOpE0ve+d/daTQg4aB4z0MgKlO0nymuhULe2zfxF
         vg8A==
X-Forwarded-Encrypted: i=1; AL+hErFZDvQHSHV3E16FGwfCDpSIgApENChpzzvxJyyIcfyT115h/i4J7YS830QDYn96svHU7hrDu2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaKnohMpZ9etlg7oioYe60j8H7sbFbShcHvq/5DBryHmwprCSA
	oLiK9tVraxjpBzyvhE2j5eWZTNyAm5UwnG7lDWIlBdUIHE3lpYZDg+TZ
X-Gm-Gg: AZFdTZctZ9aRlLUhx0FQyCdULxQsW2LhWuryshroE+msosmalqgYqb4vMbfbnjC4u/g
	aUPmyY0YL0nx798BBCHAE86EMXRu0EFW6MPdSc6EDfRViKVz3uUonBuIFiRRnSRU77gVHD0uM7C
	aTOAXQOerEhtnVylFgDqrNkmC0VICklwcFvXuTc6cEQNIOFJVRcU5WfxWRTIY1Afccd/O4rI14B
	1vonpFOnysAXLAShNTauQGq8oJmn/s5fpuHhSDj1pZ0sXDWUqHK9Phuf/OUsBYMgMIJ/XWERdAB
	KDbzbTQo93qByu/Hh67yvCb3z9gUh2P5x0soIaouXEwaZXRRLwfWhissRWyUWLRIvXrMhReiy9P
	lXWZqsd/XA4gXePZkW/quETnlkT97AoLa0QOzbiTeeo2l5ELWfy1wU3j7uQnpfa460iWbJ9Eoa6
	GnTPd8wXX8KQvsxVUqpQ8K8cScM2HFVnnlsYNGugMQQol0A5Rmu5450EyEOXBSO1uSSGN5R86J9
	USWg2R22yDJKMxT0EujDozSYG52VB2/2dzbDSUUdUfg28Pq17jByZ5ikRkCX0ePGCx4WvsKegHj
	8JvtUMLok4rkSmHS8xLQqJcYzzeSBYT2oxPojamk4CUoVGLiJjZmGAO/ckN++96M3+PHRY0Xm80
	VF/+blm9i+gaFkZEaVlZTPHRFP7hQjA==
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr39547519eec.6.1798684430488;
        Wed, 30 Dec 2026 18:33:50 -0800 (PST)
Received: from localhost.localdomain (c-24-5-74-208.hsd1.ca.comcast.net. [24.5.74.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm33087491eec.5.2026.12.30.18.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:33:50 -0800 (PST)
From: "R. A. Yin" <ryingp@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Hui Peng <benquike@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"R. A. Yin" <ryingp@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] ppp: pptp: fix out-of-bounds read on short payload_len in pptp_rcv_core()
Date: Wed, 30 Dec 2026 18:31:45 -0800
Message-ID: <20261230-pptp-short-payload-v2-1-ryingp@gmail.com>
X-Mailer: git-send-email 2.46.0.windows.1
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

From: Hui Peng <benquike@gmail.com>

payload_len is the payload size that the sender wrote in the packet.
pptp_rcv_core() pulls headersize + payload_len bytes into the linear
data, and then looks at the payload without checking that it is long
enough:

 - If the sequence number is old, it reads payload[0] to payload[4], to
   let LCP echo packets through.
 - If the packet is accepted, it reads payload[0] and payload[1], and
   removes them if they are the PPP address and control fields.

If payload_len is smaller than that, the bytes were never pulled.  The
code then reads whatever is in the buffer after the linear data.

The second case can also panic.  If the stale bytes look like the address
and control fields, the code calls skb_pull(skb, 2).  The skb->len < 3
check before it does not help: skb->len also counts data in fragments,
while skb_pull() can only remove linear data and otherwise hits the BUG()
in __skb_pull().  This can be triggered from another machine:

  kernel BUG at ./include/linux/skbuff.h:2840!
  RIP: 0010:skb_pull+0x32/0x40
  Call Trace:
   pptp_rcv_core
   __sk_receive_skb
   gre_rcv
   ip_protocol_deliver_rcu

Do the first test only if payload_len is at least 5, and the second only
if it is at least 2.  The bytes are then known to be linear, both for
reading and for skb_pull().  A shorter payload cannot contain what the
tests look for.  Do not drop it, because a single byte can be a valid
frame with a compressed protocol field.

Check payload_len and not skb->len, because only payload_len bytes of the
payload are known to be linear.

The panic was found by an AI code review (Claude), which also prepared
this version of the patch.  It was triggered on an unmodified v7.4
kernel, in User Mode Linux with a tap device and between QEMU machines
(e1000, e1000e, virtio-net and pcnet32; not on real hardware).  With the
patch the reproducers no longer have any effect (checked with the tap
device, e1000 and e1000e), and 24 test packets (IP and LCP, with and
without ack, compressed protocol field, fragments, old sequence numbers)
are delivered to PPP exactly as before.  pptp.c is the same in v7.4 and in
current mainline (f69035c81d74).  The selftests were not run; none of
them covers PPTP.

Fixes: 00959ade36ac ("PPTP: PPP over IPv4 (Point-to-Point Tunneling Protocol)")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
[R. A. Yin: keep one-byte payloads, rewrite the changelog, test]
Signed-off-by: R. A. Yin <ryingp@gmail.com>
---
v2:
  - do not drop one-byte payloads, a compressed protocol field alone is a
    valid frame (Sashiko review of v1)
  - check payload_len >= 2 at the address/control test instead
  - describe the panic, add Cc: stable
v1: https://lore.kernel.org/netdev/20260919212856.3241262-1-benquike@gmail.com/

Sent with Hui's agreement. Hui is still the author.

I will send the reproducer to the maintainers privately.

 drivers/net/ppp/pptp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ppp/pptp.c b/drivers/net/ppp/pptp.c
index a797a0606f6b..7aca03ef737a 100644
--- a/drivers/net/ppp/pptp.c
+++ b/drivers/net/ppp/pptp.c
@@ -317,16 +317,19 @@ static int pptp_rcv_core(struct sock *sk, struct sk_buff *skb)
 	payload = skb->data + headersize;
 	/* check for expected sequence number */
 	if (seq < opt->seq_recv + 1 || WRAPPED(opt->seq_recv, seq)) {
-		if ((payload[0] == PPP_ALLSTATIONS) && (payload[1] == PPP_UI) &&
-				(PPP_PROTOCOL(payload) == PPP_LCP) &&
-				((payload[4] == PPP_LCP_ECHOREQ) || (payload[4] == PPP_LCP_ECHOREP)))
+		if (payload_len >= 5 &&
+		    payload[0] == PPP_ALLSTATIONS && payload[1] == PPP_UI &&
+		    PPP_PROTOCOL(payload) == PPP_LCP &&
+		    (payload[4] == PPP_LCP_ECHOREQ ||
+		     payload[4] == PPP_LCP_ECHOREP))
 			goto allow_packet;
 	} else {
 		opt->seq_recv = seq;
 allow_packet:
 		skb_pull(skb, headersize);
 
-		if (payload[0] == PPP_ALLSTATIONS && payload[1] == PPP_UI) {
+		if (payload_len >= 2 &&
+		    payload[0] == PPP_ALLSTATIONS && payload[1] == PPP_UI) {
 			/* chop off address/control */
 			if (skb->len < 3)
 				goto drop;
-- 
2.34.1


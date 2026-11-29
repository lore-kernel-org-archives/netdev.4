Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972424;
	b=kMJsFb+BPD0nQ2joNIXMDkDlO7Nhso37ttUqiuFAV1ipS1iciqCf1GaIrj7POUICnCkt
	 RSFe1/Ph820KvRkLOMWZFvT1ecVMTtscoBlnyl0fpEwZbLG7nEDzmSnjyG+B60XseB8Ye
	 n/W1RxEMqviGBfO/nk+lEFJOQLLDea9FXan6pey0m9irfSl91Gt9IDINblBlxeUW30IfS
	 gVNDmkAc5gAJo9YPJOZ2Bxu9uipxsbH/ChC+9I/opGNnB1PLgWDQE98n9RiylPQnHCZMp
	 5FBB5ucDZHxiRze1uJ8Yj5/aPR/6gLlfJMZCRENp1SwZacp/t1GDj+hoK+Txu35um1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jtSY6oKTRsaIs0Cgr90F3Or7+HT5JF+8oKIR3/wLqcs=;
	b=d8Hhtx0bI5oyQ0XAmhaMWUUCA+P0usXGxJ7sZZYEVzUwQvlNTWwyou/HIkazcgrZWPRv
	 kwtd6OaxyBBNgvYNp/95U7Y/zzo9YJ5i0MDvac9tTmJ8EzrMjsi2dCO6BR5aDUseS66Pt
	 12fmdYaDgv42mWlR/Q0yhYtI3y1A3ivQAGGJ83W/d80iHtE2ngfcQvhpEcby3gmzBbAp9
	 2juU9nXflCQE1uiAx0TYn5oBANiGVQwj06QgSHkkASFOq5aCy1RQoNUzp+N4p/71WEOUc
	 1ifAFHfKgVleM3xAUo/OP2OYnnpGzx4QPf/pXZETYQ7b6saQzCDxKMsjGR+PMvklx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COORLvmQ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657E8606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 17:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657E8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COORLvmQ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso40305205e9.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 09:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795972423; x=1796577223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jtSY6oKTRsaIs0Cgr90F3Or7+HT5JF+8oKIR3/wLqcs=;
        b=COORLvmQjA0oaiby7PKpNhxoGa10q59YiBEcKXWG+Ydjt4Z31ivoy7sU6CM2xDqHng
         MrC9l3p+uRjX1wu2i4E0h2TYWAwBWPJiDMaMg5+h4bUEAKnzXjD8gtGozO+ywrXQi2mA
         XBTXsgg1AmcB27SorUcxl0C1a4FWg6D6QTd6/ImDx9mP5AQgAJJBkKKdMFBK6g6/jB8R
         2qW37UuVcFNI7vfZ7jJqs/wZalz3muMELAOHd2KZwnKAb3Y5TZixft3sPXu9BM1hLwkQ
         OTxblIhe8d1RwyGyjhI7BnCDPz3b2V/texWwzNzxLC6ZMohk/PoiPVss+TEQAZqdAn8j
         ybCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972423; x=1796577223;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtSY6oKTRsaIs0Cgr90F3Or7+HT5JF+8oKIR3/wLqcs=;
        b=QapP9+2EzwS7/wie5X6BqwJ1/v62VTZIac4nZA+F7uR4p6yntwyajrCfN6mVBe8Hve
         qn/nod8HvRAlxND/fZyGJv729xkxN3eTLniqWllBTFKW6Z0g27X7jPPUElZYjGnZS2V5
         cmUINWDf531MhEte6FochljPOUDddx571UYIMtkqrq25Ai/jk2OWf1MYg10BSVSztUql
         +mRiH0x10TjO3ZmQikANTfDwiOwEW3TiKtE7AdM7DnDAVDcFO9cE323CC4enfpbTvrLR
         ZPG+EqTSb5tgSE2EVjl6r9eDHjzsQCMQk78w/eC6iTD1flkkPLhSD2Uvm4tlNfLARL+d
         NvFQ==
X-Gm-Message-State: APuU4Z9+OWAOOqZLC8NpCXGU9FIWh+Tzb4b/vu9kgBZ1rSLz0eOwI2qB
	nZryXzxuTEbVqfU/X87a2nVMJItdeCEZRz7Abxy8BMTwYwbZFlNrHntrD+Z4k0hQXJg=
X-Gm-Gg: AZFdTZf2qs/A7RJnZiErAbyATskd1nWRJlZWs1P0aOL0uGUQTH9PT1N9wqBC3H3KztS
	a4xpvrmfQTBdJ8C9haqYeUc+pJNYY+kqtvSDj+DMOFY+YkcfzxT8MwFNUiZBUUoqFXSNnRIPQCb
	J+EGcNF5yAbjLgHkZIZ8r4QCICoT+lRXVcud99es8WnO6VSDpLfJ92ApTG5VvbTsIENbSb19Jln
	47ORnZF/VSwheHBE8iDKTMGMEjitX4NkndQd6WboxP8ZYoKnF6Ul/K+dT7/nXU5ptdCHPhsnSbk
	g1DHZfH4Jc3uJkkqPfvU98b9b0iFSJhku970Ts+rtcc79+aI/382XoQHu0M5SnuMPg1j6J5S3Qf
	VcFMW17I0TDQnlap5pKVuCocqwEuY9bDkZvFFWOTPJQaz6GfcsXmUeWhhw7mBQRNwyg3it0jCUP
	8gtUd/4G5V/Bh/EOnkRvWrembIk8PYtAZEIEd0zB7FGwoCL9xsGVPaTDA3Bt0UfTVHjCxSY69Mv
	b/fIdlEOSnphUTPxOQ9m8JEhafjk4Lwr2vzV+SX+A9qpb0ycMAnTtCS9+xBFV61PKi5tArMEZLh
	uHm6/xsSaSKSRalCQBtVgSBPgzgmYMtod4nu0ztX7g2aAUQg9stViT/epSmjOJG+7YEtq9u29Ld
	G/aVHIZZ/r57Xx/aMKyZuvVSzCpaSB7tDGkY=
X-Received: by 2002:a05:600c:3113:b0:4bb:5f45:c97f with SMTP id 5b1f17b1804b1-4bb88816b2bmr664634585e9.27.1795972422448;
        Sun, 29 Nov 2026 09:13:42 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm800962835e9.12.2026.11.29.09.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:13:41 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	peterpenkov96@gmail.com,
	maheshb@google.com,
	Janis Edvarts Lacis <janislacis06@gmail.com>
Subject: [PATCH net] tun: reject iterators that are not user backed in NAPI frags mode
Date: Sun, 29 Nov 2026 19:13:37 +0200
Message-ID: <20261129171337.815175-1-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The fragment allocation loop in tun_napi_alloc_frags() assumes that
the underlying iterator is of type ITER_IOVEC. However, an io_uring
fixed-buffer write to /dev/net/tun uses an ITER_BVEC iterator, causing
the loop to interpret bio_vec entries as iovec entries.

This can result in an SKB where the sum of the fragment sizes does
not match skb->data_len. This was reproduced using an io_uring
fixed-buffer write to a TAP device, see the reproducer code below.

Reject non user-backed iterators in tun_napi_alloc_frags() with
-EOPNOTSUPP.

The bug was discovered by looking through patchwork and seeing Willem's
response to Sashiko's review. Tested on an x86-64 QEMU guest with 4 KiB pages.

Fixes: 90e33d459407 ("tun: enable napi_gro_frags() for TUN/TAP driver")
Suggested-by: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Link: https://lore.kernel.org/netdev/willemdebruijn.kernel.3587ccd7685e2@gmail.com/
Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

For the reproduction, the following code was added right before the
tun_napi_alloc_frags() successful return:
{
	size_t frag_bytes = 0;
	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
    		frag_bytes += skb_frag_size(&skb_shinfo(skb)->frags[i]);
	printk("bvec=%d len=%u data_len=%u frag_bytes=%zu\n",
        	iov_iter_is_bvec(it), skb->len, skb->data_len,
        	frag_bytes);
}

The output in dmesg was:
[   31.723287] bvec=1 len=5042 data_len=946 frag_bytes=4096

The reproducer program prints 'written: 5042'

Compile the reproducer with :
    cc poc.c -o poc -luring

======BEGIN poc.c======
#define _GNU_SOURCE
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <netinet/udp.h>
#include <arpa/inet.h>
#include <unistd.h>
#include <net/if.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/syscall.h>
#include <sys/uio.h>

#include <liburing.h>
#include <linux/if.h>
#include <linux/if_tun.h>

// assumes that one page is 4kb
#define PACKET_PAYLOAD_SIZE 5000
#define UDP_HDR_SIZE 8

struct packet_iphdr {
    uint32_t source_addr;
    uint32_t dest_addr;
    uint8_t zeros;
    uint8_t prot;
    uint16_t length;
};

static void die(const char *s)
{
	perror(s);
	exit(EXIT_FAILURE);
}

int setup_tap(char *dev)
{
        int fd = open("/dev/net/tun", O_RDWR);
        if (fd < 0)
            return -1;

        struct ifreq ifr = {0};
        ifr.ifr_flags = IFF_TAP | IFF_NAPI | IFF_NAPI_FRAGS | IFF_NO_PI;

        if (*dev)
            strcpy(ifr.ifr_name, dev);

        int err = ioctl(fd, TUNSETIFF, (void *) &ifr);
        if (err < 0) {
            close(fd);
            return err;
        }

        strcpy(dev, ifr.ifr_name);

        int s = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
        if (s < 0)
	        die("socket");

        memset(&ifr, 0, sizeof(ifr));
        strcpy(ifr.ifr_name, dev);
	ifr.ifr_mtu = 9000;

	if (ioctl(s, SIOCSIFMTU, &ifr) < 0)
		die("SIOCSIFMTU");

	if (ioctl(s, SIOCGIFFLAGS, &ifr) < 0)
		die("SIOCGIFFLAGS");

	ifr.ifr_flags |= IFF_UP;

	if (ioctl(s, SIOCSIFFLAGS, &ifr) < 0)
		die("SIOCSIFFLAGS");

	close(s);

    return fd;
}

static void put_be16(uint8_t *p, uint16_t value)
{
	p[0] = value >> 8;
	p[1] = value & 0xff;
}

static uint16_t ipv4_checksum(const uint8_t *ip)
{
	uint32_t sum = 0;

	for (size_t i = 0; i < 20; i += 2)
		sum += ((uint16_t)ip[i] << 8) | ip[i + 1];

	while (sum >> 16)
		sum = (sum & 0xffff) + (sum >> 16);

	return (uint16_t)~sum;
}

static ssize_t build_udp_packet(uint8_t *frame)
{
	enum { ETH_LEN = 14, IP_LEN = 20, UDP_LEN = 8, ETH_MIN = 60 };
	const uint8_t src_mac[6] = {0}, dst_mac[6] = {0};
	size_t udp_len, ip_len, frame_len;
	struct sockaddr_in src_ip, dst_ip;
	uint16_t src_port = 12345;
	uint16_t dst_port = 12345;
	uint8_t *ip, *udp;

        if (inet_pton(AF_INET, "192.0.2.1", &src_ip.sin_addr) != 1) {
            perror("inet_pton(src)");
            return -1;
        }

        if (inet_pton(AF_INET, "192.0.2.2", &dst_ip.sin_addr) != 1) {
            perror("inet_pton(dst)");
            return -1;
        }

	udp_len = UDP_LEN + PACKET_PAYLOAD_SIZE ;
	ip_len = IP_LEN + udp_len;
	frame_len = ETH_LEN + ip_len;
	if (frame_len < ETH_MIN)
		frame_len = ETH_MIN;

	memset(frame, 0, frame_len);
	memcpy(frame, dst_mac, 6);
	memcpy(frame + 6, src_mac, 6);
	put_be16(frame + 12, 0x0800);

	ip = frame + ETH_LEN;
	ip[0] = 0x45;
	put_be16(ip + 2, ip_len);
	ip[8] = 64;
	ip[9] = IPPROTO_UDP;
	memcpy(ip + 12, &src_ip.sin_addr, 4);
	memcpy(ip + 16, &dst_ip.sin_addr, 4);
	put_be16(ip + 10, ipv4_checksum(ip));

	udp = ip + IP_LEN;
	put_be16(udp, src_port);
	put_be16(udp + 2, dst_port);
	put_be16(udp + 4, udp_len);

	return (ssize_t)frame_len;
}

int main()
{
    char dev_name[IFNAMSIZ] = "tun0";
    struct io_uring_sqe *sqe;
    struct io_uring_cqe *cqe;
    struct io_uring ring;
    uint8_t *packet;
    struct iovec iov;
    int packet_size;
    int tap_fd;

    tap_fd = setup_tap(dev_name);
    if (tap_fd < 0)
        die("setup_tap");

    if (posix_memalign((void **)&packet, 4096, 8192)) {
		fprintf(stderr, "posix_memalign failed\n");
		return EXIT_FAILURE;
	}

    packet_size = build_udp_packet(packet);
    if (packet_size < 0)
        die("build_udp_packet");

    io_uring_queue_init(1, &ring, 0);
    sqe = io_uring_get_sqe(&ring);

	iov = (struct iovec){
		.iov_base = packet,
		.iov_len = 8192,
	};
    io_uring_register_buffers(&ring, &iov, 1);
    io_uring_prep_write_fixed(sqe, tap_fd, packet, packet_size, 0, 0);
    io_uring_sqe_set_data(sqe, dev_name);  // use dev_name, does not matter
    io_uring_submit(&ring);

    // get response
    if (io_uring_wait_cqe(&ring, &cqe) < 0)
        die("io_uring_wait_cqe");
    if (cqe->res < 0) {
        errno = -cqe->res;
        perror("io_uring_wait_cqe()->res");
        die("");
    }

    printf("written: %d\n", cqe->res);

    io_uring_cqe_seen(&ring, cqe);
    return 0;
}
======END poc.c========
---
 drivers/net/tun.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index ae05b1e58aba..864945f2fac2 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1502,6 +1502,9 @@ static struct sk_buff *tun_napi_alloc_frags(struct tun_file *tfile,
 	int err;
 	int i;
 
+	if (!user_backed_iter(it))
+		return ERR_PTR(-EOPNOTSUPP);
+
 	if (it->nr_segs > MAX_SKB_FRAGS + 1 ||
 	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN))
 		return ERR_PTR(-EMSGSIZE);
-- 
2.43.0


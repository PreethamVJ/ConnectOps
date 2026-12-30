<?php

declare(strict_types=1);

return [
    'products' => [
        'name'        => 'products',
        'label'       => 'E-commerce (Products)',
        'type'        => 'ecommerce',
        'entity'      => 'product',
        'class'       => \ConnectOps\Connector\ProductStoreConnector::class,
        'endpoint'    => $_ENV['FAKESTORE_API_BASE'] ?? 'https://fakestoreapi.com',
        'active'      => true,
        'mock'        => false,
    ],
    'payments' => [
        'name'        => 'payments',
        'label'       => 'Payment Service',
        'type'        => 'payment',
        'entity'      => 'order',
        'class'       => \ConnectOps\Connector\PaymentConnector::class,
        'endpoint'    => $_ENV['PAYMENT_API_BASE'] ?? '',
        'active'      => true,
        'mock'        => true,
    ],
    'shipping' => [
        'name'        => 'shipping',
        'label'       => 'Shipping Service',
        'type'        => 'shipping',
        'entity'      => 'shipment',
        'class'       => \ConnectOps\Connector\ShippingConnector::class,
        'endpoint'    => $_ENV['SHIPPING_API_BASE'] ?? '',
        'active'      => true,
        'mock'        => true,
    ],
];
